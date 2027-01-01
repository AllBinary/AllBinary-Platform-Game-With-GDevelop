# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDNativeDirectories
extends GDDirectories

const jinterfaces_GDNativeDirectories = " "
const jclassname_GDNativeDirectories = "org.allbinary.game.canvas.GDNativeDirectories"
var desktop_pGDNativeDirectories = null
var documents_pGDNativeDirectories = null

func jfields_GDNativeDirectories():
    return self

static func installConfigured_0():
    var root = System.getProperty_2("allbinary.gd.directoryRoot", "")
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_isEmpty_0(root):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var jcN86134 = File.new().jinit_File_1(root)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN86121 = GDNativeDirectories.new().jinit_GDNativeDirectories_1(jcN86134)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDDirectories.install_1(jcN86121)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException") or J.jinstanceof(JThrowable.pending, "SecurityException")):
        var invalidRoot = JThrowable.take()
        var jcN86194 = GDDirectories.new().jinit_GDDirectories_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        GDDirectories.install_1(jcN86194)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func jinit_GDNativeDirectories_1(root):
    super.jinit_GDDirectories_0()
    self.jfields_GDNativeDirectories()
    var approved = GDNativeDirectories.existing_1(root)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86378 = File.new().jinit_File_2(approved, "Desktop")
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86361 = GDNativeDirectories.existing_1(jcN86378)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.desktop_pGDNativeDirectories = jcN86361
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86444 = File.new().jinit_File_2(approved, "Documents")
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86427 = GDNativeDirectories.existing_1(jcN86444)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.documents_pGDNativeDirectories = jcN86427
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

static func existing_1(directory):
    var jcN86554 = directory.isAbsolute_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((((not jcN86554) or (directory.getParentFile_0() == null)) or (not AbFileSystem.getInstance_0().isDirectory_1(directory.getPath_0()))) or (not directory.equals_1(directory.getCanonicalFile_0())))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IOException.new().jinit_IOException_1("Expected an existing, canonical directory"))
        return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return directory

func desktopPath_0():
    return self.desktop_pGDNativeDirectories.getPath_0()

func documentsPath_0():
    return self.documents_pGDNativeDirectories.getPath_0()

static func validLeaf_1(name):
    var jcN86944 = J.s_isEmpty_0(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN86944 or (J.s_length_0(name) > 255)) or (not J.s_equals_1(name, J.s_trim_0(name)))) or J.s_endsWith_1(name, "."))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var index = 0
        while ((index < J.s_length_0(name))) and not (jexc_pending[0] and JThrowable.pending != null):
            var c = J.s_charAt_1(name, index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((((((not Character.isLetterOrDigit_1(c)) and (c != 32)) and (c != 95)) and (c != 45)) and (c != 46))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dot = J.s_indexOf_1(name, 46)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var base = J.d_trim_0(((name if (dot < 0) else J.s_substring_2(name, 0, dot))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN87523 = J.s_isEmpty_0(base)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((((jcN87523 or J.s_equalsIgnoreCase_1(base, "con")) or J.s_equalsIgnoreCase_1(base, "prn")) or J.s_equalsIgnoreCase_1(base, "aux")) or J.s_equalsIgnoreCase_1(base, "nul"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN87666 = J.s_length_0(base)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((jcN87666 != 4) or (not Character.isDigit_1(J.s_charAt_1(base, 3)))) or (((not J.s_regionMatches_5(base, true, 0, "com", 0, 3)) and (not J.s_regionMatches_5(base, true, 0, "lpt", 0, 3)))))

func makeDirectory_1(path):
    while true:
        var parent = null
        var jcN87957 = desktopPath_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN87968 = FileSystem.PathDelimiter_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if (J.s_startsWith_1(path, (jcN87957 + jcN87968))) and not (jexc_pending[0] and JThrowable.pending != null):
            parent = self.desktop_pGDNativeDirectories
        elif jexc_pending[0] and JThrowable.pending != null: break
        elif (J.s_startsWith_1(path, (documentsPath_0() + FileSystem.PathDelimiter_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            parent = self.documents_pGDNativeDirectories
        elif jexc_pending[0] and JThrowable.pending != null: break
        else:
            return false
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN88174 = parent.getPath_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN88167 = J.d_length_0(jcN88174)
        if jexc_pending[0] and JThrowable.pending != null: break
        var leaf = J.s_substring_1(path, (((int(jcN88167 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((not GDNativeDirectories.validLeaf_1(leaf))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN88296 = GDNativeDirectories.existing_1(parent)
        if jexc_pending[0] and JThrowable.pending != null: break
        var child = File.new().jinit_File_2(jcN88296, leaf)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN88377 = child.getCanonicalFile_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN88360 = child.equals_1(jcN88377)
        if jexc_pending[0] and JThrowable.pending != null: break
        if (((not jcN88360) or AbFileSystem.getInstance_0().isDirectoryOrFile_1(child.getPath_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var jreturnN88456 = child.mkdir_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        return jreturnN88456
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException") or J.jinstanceof(JThrowable.pending, "SecurityException")):
        var invalidDirectory = JThrowable.take()
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
func makeDirectory_1_String(path):
    return makeDirectory_1(path)

