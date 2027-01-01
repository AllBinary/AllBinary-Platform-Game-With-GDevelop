# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import org.allbinary.game.canvas.GDTextInputFocus
# java-import org.allbinary.game.layout.GDClipboard
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.dnd.Clipboard
# java-import org.eclipse.swt.dnd.TextTransfer
# java-import org.eclipse.swt.dnd.Transfer
# java-import org.eclipse.swt.widgets.Display
# java-import org.eclipse.swt.widgets.Event
# java-import org.eclipse.swt.widgets.Listener

# extends GDClipboard: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtClipboard <: JObject
    isWatching_pGDSwtClipboard::Bool
    GDSwtClipboard() = new(false)
end


function initFieldsGDSwtClipboard(this::GDSwtClipboard)
    
    nothing
end

function initGDSwtClipboard(this::GDSwtClipboard)
    jInitBase(:GDClipboard, this)
    initFieldsGDSwtClipboard(this)
end

function newGDSwtClipboard()
    this = GDSwtClipboard()
    initGDSwtClipboard(this)
    this
end


function watchPaste(this::GDSwtClipboard)
        local display = AllBinary.getDefault(Display)
        if AllBinary.isDisposed(display)
            return
        end
        AllBinary.asyncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtClipboard_1()
    jObject.jmethod1 = function (jAnonThis)
                AllBinary.watch(jEnclosing(this, GDSwtClipboard), display)
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function watch(this::GDSwtClipboard, display::jOverloadType(:Display))
        if this.isWatching_pGDSwtClipboard || AllBinary.isDisposed(display)
            return
        end
        this.isWatching_pGDSwtClipboard = true
        AllBinary.addFilter(display, staticGet_KeyDown(SWT), (let jObject = JAnonymous_org_allbinary_game_init_GDSwtClipboard_2()
    jObject.jmethod1 = function (jAnonThis, event::jOverloadType(:Event))
                if AllBinary.isTaken(GDSwtClipboard, display, event)
                    event.type_ = staticGet_None(SWT)
                    event.doit = false
                end
        nothing
    end
    jAnonymousInit(jObject, :Listener)
    jObject
end))
        nothing
end


function isTaken(::Type{GDSwtClipboard}, display::jOverloadType(:Display), event::jOverloadType(:Event))
        local keys::Int32 = event.stateMask & staticGet_MODIFIER_MASK(SWT)
        local isControl::Bool = keys == staticGet_MOD1(SWT) || keys == (staticGet_MOD1(SWT) | staticGet_SHIFT(SWT))
        if keys == staticGet_MOD1(SWT) && event.keyCode == UInt16('v') || keys == staticGet_SHIFT(SWT) && event.keyCode == staticGet_INSERT(SWT)
            return AllBinary.paste(GDSwtClipboard, display)
        end
        if keys == staticGet_MOD1(SWT) && (event.keyCode == UInt16('c') || event.keyCode == UInt16('x'))
            local text = AllBinary.copy(AllBinary.getInstance(GDTextInputFocus), event.keyCode == UInt16('x'))
            if jLength(text) > (0 % Int32)
                AllBinary.copy(GDSwtClipboard, display, text)
                return true
            end
        end
        local typed::UInt16 = (isControl && event.keyCode > (31 % Int32) && event.keyCode < (127 % Int32) ? jConditionalAs(jNarrow(UInt16, event.keyCode), jConditionalType(UInt16, jFieldType(event, :character))) : jConditionalAs(event.character, jConditionalType(UInt16, jFieldType(event, :character))))
        return AllBinary.key(AllBinary.getInstance(GDTextInputFocus), AllBinary.key(GDSwtClipboard, event.keyCode), (typed < (32 % Int32) || typed == (127 % Int32) ? jNarrow(UInt16, (0 % Int32)) : typed), (keys & staticGet_SHIFT(SWT)) != (0 % Int32), isControl)
end


function key(::Type{GDSwtClipboard}, code)
        if code == staticGet_BS(SWT)
            return jAs(Int32, staticGet_KEY_BACKSPACE(GDTextInputFocus))
        end
        if code == staticGet_DEL(SWT)
            return jAs(Int32, staticGet_KEY_DELETE(GDTextInputFocus))
        end
        if code == staticGet_ARROW_LEFT(SWT)
            return jAs(Int32, staticGet_KEY_LEFT(GDTextInputFocus))
        end
        if code == staticGet_ARROW_RIGHT(SWT)
            return jAs(Int32, staticGet_KEY_RIGHT(GDTextInputFocus))
        end
        if code == staticGet_HOME(SWT)
            return jAs(Int32, staticGet_KEY_HOME(GDTextInputFocus))
        end
        if code == staticGet_END(SWT)
            return jAs(Int32, staticGet_KEY_END(GDTextInputFocus))
        end
        if code == staticGet_CR(SWT) || code == staticGet_KEYPAD_CR(SWT)
            return jAs(Int32, staticGet_KEY_ENTER(GDTextInputFocus))
        end
        return jAs(Int32, (code == staticGet_ESC(SWT) ? staticGet_KEY_ESCAPE(GDTextInputFocus) : staticGet_KEY_NONE(GDTextInputFocus)))
end


function copy(::Type{GDSwtClipboard}, display::jOverloadType(:Display), text)
        local clipboard = AllBinary.newClipboard(display)
        try
            AllBinary.setContents(clipboard, Any[text], Any[AllBinary.getInstance(TextTransfer)])
        finally
            AllBinary.dispose(clipboard)
        end
        nothing
end


function paste(::Type{GDSwtClipboard}, display::jOverloadType(:Display))
        local clipboard = AllBinary.newClipboard(display)
        try
            local text = AllBinary.getContents(clipboard, AllBinary.getInstance(TextTransfer))
            return AllBinary.paste(AllBinary.getInstance(GDTextInputFocus), (text === nothing ? "" : AllBinary.toString(text)))
        finally
            AllBinary.dispose(clipboard)
        end
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtClipboard_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtClipboard_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtClipboard_1)
    this.jmethod1(this)
end

# extends Listener: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtClipboard_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtClipboard_2() = new()
end
function handleEvent(this::JAnonymous_org_allbinary_game_init_GDSwtClipboard_2, event::jOverloadType(:Event))
    this.jmethod1(this, event)
end

