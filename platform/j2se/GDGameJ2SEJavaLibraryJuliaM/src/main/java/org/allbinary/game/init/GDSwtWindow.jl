# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import org.allbinary.game.canvas.GDProjectEditor
# java-import org.allbinary.game.layout.GDWindow
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.widgets.Display
# java-import org.eclipse.swt.widgets.Event
# java-import org.eclipse.swt.widgets.Listener
# java-import org.eclipse.swt.widgets.Shell

# extends GDWindow: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtWindow <: JObject
    isWatching_pGDSwtWindow::Bool
    GDSwtWindow() = new(false)
end


function initFieldsGDSwtWindow(this::GDSwtWindow)
    
    nothing
end

function initGDSwtWindow(this::GDSwtWindow)
    jInitBase(:GDWindow, this)
    initFieldsGDSwtWindow(this)
end

function newGDSwtWindow()
    this = GDSwtWindow()
    initGDSwtWindow(this)
    this
end


function watchClose(this::GDSwtWindow)
        local display = AllBinary.getDefault(Display)
        if AllBinary.isDisposed(display)
            return
        end
        AllBinary.asyncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtWindow_1()
    jObject.jmethod1 = function (jAnonThis)
                AllBinary.watch(jEnclosing(this, GDSwtWindow), display)
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function watch(this::GDSwtWindow, display::jOverloadType(:Display))
        if this.isWatching_pGDSwtWindow || AllBinary.isDisposed(display)
            return
        end
        this.isWatching_pGDSwtWindow = true
        AllBinary.addFilter(display, staticGet_Close(SWT), (let jObject = JAnonymous_org_allbinary_game_init_GDSwtWindow_2()
    jObject.jmethod1 = function (jAnonThis, event::jOverloadType(:Event))
                if !(Base.isa(event.widget, Shell))
                    return
                end
                local shell = (event.widget)
                if AllBinary.getParent(shell) !== nothing || AllBinary.mayClose(AllBinary.getInstance(GDProjectEditor))
                    return
                end
                event.doit = false
                event.type_ = staticGet_None(SWT)
                if AllBinary.getMinimized(shell)
                    AllBinary.setMinimized(shell, false)
                end
                AllBinary.setActive(shell)
        nothing
    end
    jAnonymousInit(jObject, :Listener)
    jObject
end))
        nothing
end


function close(this::GDSwtWindow)
        local display = AllBinary.getDefault(Display)
        if AllBinary.isDisposed(display)
            return
        end
        AllBinary.asyncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtWindow_3()
    jObject.jmethod1 = function (jAnonThis)
                AllBinary.closeShells(GDSwtWindow, display)
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function closeShells(::Type{GDSwtWindow}, display::jOverloadType(:Display))
        if AllBinary.isDisposed(display)
            return
        end
        local shells = AllBinary.getShells(display)
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(shells)
            if !AllBinary.isDisposed(shells[index + 1]) && AllBinary.getParent(shells[index + 1]) === nothing
                AllBinary.dispose(shells[index + 1])
            end
                index += Int32(1)
            end
        end
        nothing
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtWindow_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtWindow_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtWindow_1)
    this.jmethod1(this)
end

# extends Listener: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtWindow_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtWindow_2() = new()
end
function handleEvent(this::JAnonymous_org_allbinary_game_init_GDSwtWindow_2, event::jOverloadType(:Event))
    this.jmethod1(this, event)
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtWindow_3 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtWindow_3() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtWindow_3)
    this.jmethod1(this)
end

