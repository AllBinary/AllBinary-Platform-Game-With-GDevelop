# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.io.File
# java-import java.io.IOException
# java-import org.allbinary.logic.io.file.AbFileSystem
# java-import org.allbinary.logic.io.file.FileSystem

# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
# extends GDDirectories: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDNativeDirectories <: JObject
    desktop_pGDNativeDirectories::Any
    documents_pGDNativeDirectories::Any
    GDNativeDirectories() = new(nothing, nothing)
end


function initFieldsGDNativeDirectories(this::GDNativeDirectories)
    
    
    nothing
end


function installConfigured(::Type{GDNativeDirectories})
        local root = AllBinary.getProperty(System, "allbinary.gd.directoryRoot", "")
        if Base.isempty(root)
            return
        end
        try
            AllBinary.install(GDDirectories, AllBinary.newGDNativeDirectories(AllBinary.newFile(root)))
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :IOException) || jCatches(jE, :SecurityException)
            AllBinary.install(GDDirectories, AllBinary.newGDDirectories())
            else
                rethrow()
            end
        end
        nothing
end


function initGDNativeDirectories(this::GDNativeDirectories, root::jOverloadType(:File))
        jInitBase(:GDDirectories, this)
        initFieldsGDNativeDirectories(this)
        local approved = AllBinary.existing(GDNativeDirectories, root)
        this.desktop_pGDNativeDirectories = AllBinary.existing(GDNativeDirectories, AllBinary.newFile(approved, "Desktop"))
        this.documents_pGDNativeDirectories = AllBinary.existing(GDNativeDirectories, AllBinary.newFile(approved, "Documents"))
        nothing
end

function newGDNativeDirectories(root::jOverloadType(:File))
    initializeJavaClass(GDNativeDirectories)
    this = GDNativeDirectories()
    initGDNativeDirectories(this, root)
    this
end


function existing(::Type{GDNativeDirectories}, directory::jOverloadType(:File))
        if !AllBinary.isAbsolute(directory) || AllBinary.getParentFile(directory) === nothing || !AllBinary.isDirectory(AllBinary.getInstance(AbFileSystem), AllBinary.getPath(directory)) || !AllBinary.equals(directory, AllBinary.getCanonicalFile(directory))
            throw(jNewException("IOException", "Expected an existing, canonical directory"))
        end
        return directory
end


function desktopPath(this::GDNativeDirectories)
        return AllBinary.getPath(this.desktop_pGDNativeDirectories)
end


function documentsPath(this::GDNativeDirectories)
        return AllBinary.getPath(this.documents_pGDNativeDirectories)
end


function validLeaf(::Type{GDNativeDirectories}, name)
        if Base.isempty(name) || jLength(name) > (255 % Int32) || !(name == jTrim(name)) || jEndsWith(name, ".")
            return false
        end
        let
            local index::Int32 = (0 % Int32)
            while index < jLength(name)
            local c::UInt16 = jCharAt(name, index)
            if !AllBinary.isLetterOrDigit(Character, c) && c != UInt16(' ') && c != UInt16('_') && c != UInt16('-') && c != UInt16('.')
                return false
            end
                index += Int32(1)
            end
        end
        local dot::Int32 = jIndexOf(name, UInt16('.'))
        local base = AllBinary.trim(((dot < (0 % Int32) ? name : jSubstring(name, (0 % Int32), dot))))
        if Base.isempty(base) || jEqualsIgnoreCase(base, "con") || jEqualsIgnoreCase(base, "prn") || jEqualsIgnoreCase(base, "aux") || jEqualsIgnoreCase(base, "nul")
            return false
        end
        return jLength(base) != (4 % Int32) || !AllBinary.isDigit(Character, jCharAt(base, (3 % Int32))) || (!AllBinary.regionMatches(base, true, (0 % Int32), "com", (0 % Int32), (3 % Int32)) && !AllBinary.regionMatches(base, true, (0 % Int32), "lpt", (0 % Int32), (3 % Int32)))
end


function makeDirectory(this::GDNativeDirectories, path)
        try
            local parent = nothing
            if jStartsWith(path, jAdd(AllBinary.desktopPath(this), AllBinary.PathDelimiter(FileSystem)))
                parent = this.desktop_pGDNativeDirectories
            elseif jStartsWith(path, jAdd(AllBinary.documentsPath(this), AllBinary.PathDelimiter(FileSystem)))
                parent = this.documents_pGDNativeDirectories
            else
                return false
            end
            local leaf = jSubstring(path, AllBinary.length(AllBinary.getPath(parent)) + (1 % Int32))
            if !AllBinary.validLeaf(GDNativeDirectories, leaf)
                return false
            end
            local child = AllBinary.newFile(AllBinary.existing(GDNativeDirectories, parent), leaf)
            if !AllBinary.equals(child, AllBinary.getCanonicalFile(child)) || AllBinary.isDirectoryOrFile(AllBinary.getInstance(AbFileSystem), AllBinary.getPath(child))
                return false
            end
            return AllBinary.mkdir(child)
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :IOException) || jCatches(jE, :SecurityException)
            return false
            else
                rethrow()
            end
        end
end

