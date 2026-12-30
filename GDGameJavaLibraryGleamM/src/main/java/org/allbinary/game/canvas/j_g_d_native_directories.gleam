// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNativeDirectories

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__installconfigured(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_root = jr.call_static("System", "getProperty_2", [jr.JStr("allbinary.gd.directoryRoot"), jr.JStr("")])
            case jr.truth(jr.call(l_root, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            jr.call_static("GDDirectories", "install_1", [jr.new("GDNativeDirectories", [jr.new("File", [l_root])])])
            Nil
        }, [#(["IOException", "SecurityException"], fn(l_invalid_root) { {
            jr.call_static("GDDirectories", "install_1", [jr.new("GDDirectories", [])])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m5__existing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_directory] = jargs
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_directory, "isAbsolute_0", []))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_directory, "getParentFile_0", []), jr.JNull) }) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.call_static("AbFileSystem", "getInstance_0", []), "isDirectory_1", [jr.call(l_directory, "getPath_0", [])])) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_directory, "equals_1", [jr.call(l_directory, "getCanonicalFile_0", [])])) }) {
            True -> {
            jr.throw(jr.new("IOException", [jr.JStr("Expected an existing, canonical directory")]))
            Nil
        }
            False -> Nil
        }
    l_directory
}

fn c1_m6__desktoppath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "desktop"), "getPath_0", [])
}

fn c1_m7__documentspath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "documents"), "getPath_0", [])
}

fn c1_m8__validleaf(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_name, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.gt(jr.call(l_name, "length_0", []), jr.JInt(255)) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_name, "equals_1", [jr.call(l_name, "trim_0", [])])) }) { True -> jr.JBool(True) False -> jr.call(l_name, "endsWith_1", [jr.JStr(".")]) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_name, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_c = jr.as_c(jr.call(l_name, "charAt_1", [jr.get(l_index)]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call_static("Character", "isLetterOrDigit_1", [l_c]))) { True -> jr.ne(l_c, jr.JChar(32)) False -> jr.JBool(False) }) { True -> jr.ne(l_c, jr.JChar(95)) False -> jr.JBool(False) }) { True -> jr.ne(l_c, jr.JChar(45)) False -> jr.JBool(False) }) { True -> jr.ne(l_c, jr.JChar(46)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            let l_dot = jr.as_i(jr.call(l_name, "indexOf_1", [jr.JChar(46)]))
            let l_base = jr.call(case jr.truth(jr.lt(l_dot, jr.JInt(0))) { True -> l_name False -> jr.call(l_name, "substring_2", [jr.JInt(0), l_dot]) }, "trim_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_base, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(l_base, "equalsIgnoreCase_1", [jr.JStr("con")]) }) { True -> jr.JBool(True) False -> jr.call(l_base, "equalsIgnoreCase_1", [jr.JStr("prn")]) }) { True -> jr.JBool(True) False -> jr.call(l_base, "equalsIgnoreCase_1", [jr.JStr("aux")]) }) { True -> jr.JBool(True) False -> jr.call(l_base, "equalsIgnoreCase_1", [jr.JStr("nul")]) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(case jr.truth(jr.ne(jr.call(l_base, "length_0", []), jr.JInt(4))) { True -> jr.JBool(True) False -> jr.not(jr.call_static("Character", "isDigit_1", [jr.call(l_base, "charAt_1", [jr.JInt(3)])])) }) { True -> jr.JBool(True) False -> case jr.truth(jr.not(jr.call(l_base, "regionMatches_5", [jr.JBool(True), jr.JInt(0), jr.JStr("com"), jr.JInt(0), jr.JInt(3)]))) { True -> jr.not(jr.call(l_base, "regionMatches_5", [jr.JBool(True), jr.JInt(0), jr.JStr("lpt"), jr.JInt(0), jr.JInt(3)])) False -> jr.JBool(False) } })
        jr.JNull
    })
}

fn c1_m9__makedirectory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_parent = jr.cell(jr.JNull)
            case jr.truth(jr.call(l_path, "startsWith_1", [jr.add(jr.call(this, "desktopPath_0", []), jr.call_static("FileSystem", "PathDelimiter_0", []))])) {
                True -> {
                jr.set(l_parent, jr.get_field(this, "desktop"))
                Nil
            }
                False -> case jr.truth(jr.call(l_path, "startsWith_1", [jr.add(jr.call(this, "documentsPath_0", []), jr.call_static("FileSystem", "PathDelimiter_0", []))])) {
                True -> {
                jr.set(l_parent, jr.get_field(this, "documents"))
                Nil
            }
                False -> {
                jr.ret(jr.JBool(False))
                Nil
            }
            }
            }
            let l_leaf = jr.call(l_path, "substring_1", [jr.add(jr.call(jr.call(jr.get(l_parent), "getPath_0", []), "length_0", []), jr.JInt(1))])
            case jr.truth(jr.not(jr.call_static("GDNativeDirectories", "validLeaf_1", [l_leaf]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_child = jr.new("File", [jr.call_static("GDNativeDirectories", "existing_1", [jr.get(l_parent)]), l_leaf])
            case jr.truth(case jr.truth(jr.not(jr.call(l_child, "equals_1", [jr.call(l_child, "getCanonicalFile_0", [])]))) { True -> jr.JBool(True) False -> jr.call(jr.call_static("AbFileSystem", "getInstance_0", []), "isDirectoryOrFile_1", [jr.call(l_child, "getPath_0", [])]) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.call(l_child, "mkdir_0", []))
            Nil
        }, [#(["IOException", "SecurityException"], fn(l_invalid_directory) { {
            jr.ret(jr.JBool(False))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_root] = jargs
    jr.super_init("GDDirectories", this, [])
    c1_jfields(this)
        let l_approved = jr.call_static("GDNativeDirectories", "existing_1", [l_root])
        jr.set_field(this, "desktop", jr.call_static("GDNativeDirectories", "existing_1", [jr.new("File", [l_approved, jr.JStr("Desktop")])]))
        jr.set_field(this, "documents", jr.call_static("GDNativeDirectories", "existing_1", [jr.new("File", [l_approved, jr.JStr("Documents")])]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNativeDirectories",
        "org.allbinary.game.canvas.GDNativeDirectories",
        "GDDirectories",
        [],
        False,
        [#("desktop", jr.JNull), #("documents", jr.JNull)],
        [],
        [
            jr.Method("installConfigured_0", [], True, c1_m3__installconfigured), 
            jr.Method("existing_1", ["File"], True, c1_m5__existing), 
            jr.Method("desktopPath_0", [], False, c1_m6__desktoppath), 
            jr.Method("documentsPath_0", [], False, c1_m7__documentspath), 
            jr.Method("validLeaf_1", ["String"], True, c1_m8__validleaf), 
            jr.Method("makeDirectory_1", ["String"], False, c1_m9__makedirectory), 
            jr.Method("jinit_1", ["File"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

