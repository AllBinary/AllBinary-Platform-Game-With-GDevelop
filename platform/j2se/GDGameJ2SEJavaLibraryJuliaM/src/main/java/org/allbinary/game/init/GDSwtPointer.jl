# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import org.allbinary.game.layout.GDPointer
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.graphics.Cursor
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.eclipse.swt.graphics.PaletteData
# java-import org.eclipse.swt.widgets.Display
# java-import org.eclipse.swt.widgets.Event
# java-import org.eclipse.swt.widgets.Listener
# java-import org.eclipse.swt.widgets.Shell

# extends GDPointer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtPointer <: JObject
    tracking_pGDSwtPointer::Bool
    GDSwtPointer() = new(false)
end


function initFieldsGDSwtPointer(this::GDSwtPointer)
    
    nothing
end

function initGDSwtPointer(this::GDSwtPointer)
    jInitBase(:GDPointer, this)
    initFieldsGDSwtPointer(this)
end

function newGDSwtPointer()
    this = GDSwtPointer()
    initGDSwtPointer(this)
    this
end


function watchButtons(this::GDSwtPointer)
        local display = AllBinary.getDefault(Display)
        if AllBinary.isDisposed(display)
            return
        end
        AllBinary.asyncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtPointer_1()
    jObject.jmethod1 = function (jAnonThis)
                AllBinary.track(jEnclosing(this, GDSwtPointer), display)
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function track(this::GDSwtPointer, display::jOverloadType(:Display))
        if this.tracking_pGDSwtPointer || AllBinary.isDisposed(display)
            return
        end
        this.tracking_pGDSwtPointer = true
        AllBinary.addFilter(display, staticGet_MouseDown(SWT), (let jObject = JAnonymous_org_allbinary_game_init_GDSwtPointer_2()
    jObject.jmethod1 = function (jAnonThis, event::jOverloadType(:Event))
                AllBinary.recordButton(jEnclosing(this, GDSwtPointer), event.button)
        nothing
    end
    jAnonymousInit(jObject, :Listener)
    jObject
end))
        nothing
end


function updateCursor(this::GDSwtPointer, show)
        local display = AllBinary.getDefault(Display)
        if AllBinary.isDisposed(display)
            return
        end
        AllBinary.asyncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtPointer_3()
    jObject.jmethod1 = function (jAnonThis)
                AllBinary.updateShells(jEnclosing(this, GDSwtPointer), display, show)
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function updateShells(this::GDSwtPointer, display::jOverloadType(:Display), show)
        local key = AllBinary.getName(GDSwtPointer)
        for shell in jIterable(AllBinary.getShells(display))
            if AllBinary.isDisposed(shell) || AllBinary.getParent(shell) !== nothing
                continue
            end
            if show
                if Base.isa(AllBinary.getData(shell, key), Cursor)
                    AllBinary.setCursor(shell, (AllBinary.getData(shell, jstr(key) * jstr(".original"))))
                end
            else
                if !(Base.isa(AllBinary.getData(shell, key), Cursor))
                    AllBinary.setData(shell, key, AllBinary.hiddenCursor(this, display, shell))
                end
                if AllBinary.getCursor(shell) != AllBinary.getData(shell, key)
                    AllBinary.setData(shell, jstr(key) * jstr(".original"), AllBinary.getCursor(shell))
                    AllBinary.setCursor(shell, (AllBinary.getData(shell, key)))
                end
            end
        end
        nothing
end


function hiddenCursor(this::GDSwtPointer, display::jOverloadType(:Display), shell::jOverloadType(:Shell))
        local image = AllBinary.newImageData((16 % Int32), (16 % Int32), (24 % Int32), AllBinary.newPaletteData((0xff0000 % Int32), (0xff00 % Int32), (0xff % Int32)))
        image.alphaData = jNewArray(Int8, (256 % Int32), Int8(0))
        local hidden = AllBinary.newCursor(display, image, (0 % Int32), (0 % Int32))
        AllBinary.addListener(shell, staticGet_Dispose(SWT), (let jObject = JAnonymous_org_allbinary_game_init_GDSwtPointer_4()
    jObject.jmethod1 = function (jAnonThis, event::jOverloadType(:Event))
                AllBinary.dispose(hidden)
        nothing
    end
    jAnonymousInit(jObject, :Listener)
    jObject
end))
        return hidden
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtPointer_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtPointer_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtPointer_1)
    this.jmethod1(this)
end

# extends Listener: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtPointer_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtPointer_2() = new()
end
function handleEvent(this::JAnonymous_org_allbinary_game_init_GDSwtPointer_2, event::jOverloadType(:Event))
    this.jmethod1(this, event)
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtPointer_3 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtPointer_3() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtPointer_3)
    this.jmethod1(this)
end

# extends Listener: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtPointer_4 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtPointer_4() = new()
end
function handleEvent(this::JAnonymous_org_allbinary_game_init_GDSwtPointer_4, event::jOverloadType(:Event))
    this.jmethod1(this, event)
end

