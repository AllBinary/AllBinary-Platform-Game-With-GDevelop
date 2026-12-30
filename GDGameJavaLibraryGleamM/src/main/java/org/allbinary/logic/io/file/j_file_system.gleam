// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FileSystem

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__pathexists(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.call(jr.call_static("AbFileSystem", "getInstance_0", []), "isDirectoryOrFile_1", [l_path])
}

fn c1_m2__loadstringfromfilesync(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
        let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(l_log_util, "putF_3", [l_path, l_common_strings, jr.get_field(l_common_strings, "PROCESS")])
    jr.call(jr.call_static("AbFileSystem", "getInstance_0", []), "readAsString_1", [l_path])
}

fn c1_m3__directoryname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_dir_path] = jargs
        let l_name = jr.call(jr.call_static("AbPathData", "getInstance_0", []), "removeNameFromPath_1", [l_current_dir_path])
    l_name
}

fn c1_m4__readdirectory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_dir_path, l_file_list] = jargs
    let l_file_list = jr.cell(l_file_list)
    jr.method(fn() {
            let l__p_a_g_e___s_i_z_e = jr.as_i(jr.JInt(15))
            let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
            let l_path = jr.call_static("FileSystem", "FixPath_1", [l_current_dir_path])
            let l_real_file_path_as_string_array = jr.call(jr.call_static("AbFileSystem", "getInstance_0", []), "getFilesAsStringArrayForPath_1", [l_path])
            case jr.truth(jr.eq(l_real_file_path_as_string_array, jr.JNull)) {
            True -> {
            jr.ret(jr.new_array("L", 1, [l__p_a_g_e___s_i_z_e]))
            Nil
        }
            False -> Nil
        }
            let l_total_pages = jr.as_i(jr.add(jr.div(jr.alen(l_real_file_path_as_string_array), l__p_a_g_e___s_i_z_e), jr.JInt(1)))
            jr.set(l_file_list, jr.new_array("L", 1, [jr.mul(l_total_pages, l__p_a_g_e___s_i_z_e)]))
            let l_size = jr.as_i(jr.alen(l_real_file_path_as_string_array))
            jr.call(l_log_util, "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("FileSystem::ReadDirectory - total files: ")]), "appendint_1", [l_size]), "toString_0", []), l_current_dir_path, jr.get_field(l_common_strings, "PROCESS")])
            let l_remaining_page_size = jr.as_i(jr.sub(jr.alen(jr.get(l_file_list)), jr.alen(l_real_file_path_as_string_array)))
            {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_remaining_page_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get(l_file_list), jr.get(l_index), jr.get_field(l_string_util, "EMPTY_STRING"))
            Nil
        })
            Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get(l_file_list), jr.get(l_index), jr.aget(l_real_file_path_as_string_array, jr.get(l_index)))
            Nil
        })
            Nil
        }
            jr.ret(jr.get(l_file_list))
        jr.JNull
    })
}

fn c1_m5__fixpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_path, "endsWith_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COLON")])) {
            True -> {
            jr.ret(jr.concat(l_path, jr.get_field(jr.call_static("FilePathData", "getInstance_0", []), "SEPARATORCHAR")))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_path)
        jr.JNull
    })
}

fn c1_m6__desktoppath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_static("GDScreenshot", "getInstance_0", []), "desktopPath_0", [])
}

fn c1_m7__userhomepath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_static("SystemProperties", "getInstance_0", []), "getUserHomePath_0", [])
}

fn c1_m8__pathdelimiter(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l__s_e_p_a_r_a_t_o_r = jr.as_c(jr.get_field(jr.call_static("FilePathData", "getInstance_0", []), "SEPARATORCHAR"))
    jr.as_c(l__s_e_p_a_r_a_t_o_r)
}

fn c1_m9__extensionname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_full_path] = jargs
    jr.method(fn() {
            let l_path_data = jr.call_static("AbPathData", "getInstance_0", [])
            let l_name = jr.call(l_path_data, "getNameFromPath_1", [l_full_path])
            case jr.truth(jr.call(l_name, "startsWith_1", [jr.get_field(l_path_data, "EXTENSION_SEP")])) {
            True -> {
            jr.ret(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            Nil
        }
            False -> {
            jr.ret(jr.call(l_path_data, "getExtensionWithDot_1", [l_name]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m10__main(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_args] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FileSystem",
        "org.allbinary.logic.io.file.FileSystem",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("PathExists_1", ["String"], True, c1_m1__pathexists), 
            jr.Method("LoadStringFromFileSync_1", ["String"], True, c1_m2__loadstringfromfilesync), 
            jr.Method("DirectoryName_1", ["String"], True, c1_m3__directoryname), 
            jr.Method("ReadDirectory_2", ["String", "StringArr"], True, c1_m4__readdirectory), 
            jr.Method("FixPath_1", ["String"], True, c1_m5__fixpath), 
            jr.Method("DesktopPath_0", [], True, c1_m6__desktoppath), 
            jr.Method("UserHomePath_0", [], True, c1_m7__userhomepath), 
            jr.Method("PathDelimiter_0", [], True, c1_m8__pathdelimiter), 
            jr.Method("ExtensionName_1", ["String"], True, c1_m9__extensionname), 
            jr.Method("main_1", ["StringArr"], True, c1_m10__main), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

