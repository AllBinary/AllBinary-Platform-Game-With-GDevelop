# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDWorldImage

# Passive GamepadTester row. Only the local input adapter updates controller state. 
mutable struct GDGamepadTester <: JObject
    state_pGDGamepadTester::Any
    controls_pGDGamepadTester::Any
    sceneWidth_pGDGamepadTester::Int32
    sceneHeight_pGDGamepadTester::Int32
    width_pGDGamepadTester::Int32
    height_pGDGamepadTester::Int32
    player::Int32
    GDGamepadTester() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0))
end

const GDGamepadTester_NONEValue = Ref{Any}(nothing)
const GDGamepadTester_NONESet = Ref(false)
function staticGet_NONE(::Type{GDGamepadTester})
    if !GDGamepadTester_NONESet[]
        GDGamepadTester_NONESet[] = true
        GDGamepadTester_NONEValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDGamepadTester_NONEValue[]
end
function staticSet_NONE(::Type{GDGamepadTester}, value)
    GDGamepadTester_NONESet[] = true
    GDGamepadTester_NONEValue[] = value
end
const GDGamepadTester_CELLValue = Ref{Int32}(Int32(0))
const GDGamepadTester_CELLSet = Ref(false)
function staticGet_CELL(::Type{GDGamepadTester})
    if !GDGamepadTester_CELLSet[]
        GDGamepadTester_CELLSet[] = true
        GDGamepadTester_CELLValue[] = (100 % Int32)
    end
    GDGamepadTester_CELLValue[]
end
function staticSet_CELL(::Type{GDGamepadTester}, value)
    GDGamepadTester_CELLSet[] = true
    GDGamepadTester_CELLValue[] = value
end
const GDGamepadTester_MARKERValue = Ref{Int32}(Int32(0))
const GDGamepadTester_MARKERSet = Ref(false)
function staticGet_MARKER(::Type{GDGamepadTester})
    if !GDGamepadTester_MARKERSet[]
        GDGamepadTester_MARKERSet[] = true
        GDGamepadTester_MARKERValue[] = (16 % Int32)
    end
    GDGamepadTester_MARKERValue[]
end
function staticSet_MARKER(::Type{GDGamepadTester}, value)
    GDGamepadTester_MARKERSet[] = true
    GDGamepadTester_MARKERValue[] = value
end
const GDGamepadTester_TRAVELValue = Ref{Int32}(Int32(0))
const GDGamepadTester_TRAVELSet = Ref(false)
function staticGet_TRAVEL(::Type{GDGamepadTester})
    if !GDGamepadTester_TRAVELSet[]
        GDGamepadTester_TRAVELSet[] = true
        GDGamepadTester_TRAVELValue[] = (34 % Int32)
    end
    GDGamepadTester_TRAVELValue[]
end
function staticSet_TRAVEL(::Type{GDGamepadTester}, value)
    GDGamepadTester_TRAVELSet[] = true
    GDGamepadTester_TRAVELValue[] = value
end
const GDGamepadTester_WHITEValue = Ref{Int32}(Int32(0))
const GDGamepadTester_WHITESet = Ref(false)
function staticGet_WHITE(::Type{GDGamepadTester})
    if !GDGamepadTester_WHITESet[]
        GDGamepadTester_WHITESet[] = true
        GDGamepadTester_WHITEValue[] = (0xffffff % Int32)
    end
    GDGamepadTester_WHITEValue[]
end
function staticSet_WHITE(::Type{GDGamepadTester}, value)
    GDGamepadTester_WHITESet[] = true
    GDGamepadTester_WHITEValue[] = value
end

function initFieldsGDGamepadTester(this::GDGamepadTester)
    
    this.controls_pGDGamepadTester = AllBinary.newArrayList()
    
    
    
    
    
    nothing
end


function initGDGamepadTester(this::GDGamepadTester, state::jOverloadType(:GDInstructionState), player, specs, width, height, sceneWidth, sceneHeight)
        initFieldsGDGamepadTester(this)
        this.state_pGDGamepadTester = state
        this.player = player
        this.width_pGDGamepadTester = width
        this.height_pGDGamepadTester = height
        this.sceneWidth_pGDGamepadTester = sceneWidth
        this.sceneHeight_pGDGamepadTester = sceneHeight
        for spec in jIterable(specs)
            if jArrayLength(spec) == (5 % Int32) && !AllBinary.isEmpty(spec[(2 % Int32) + 1])
                AllBinary.add(this.controls_pGDGamepadTester, AllBinary.newControl(state, spec))
            end
        end
        nothing
end

function newGDGamepadTester(state::jOverloadType(:GDInstructionState), player, specs, width, height, sceneWidth, sceneHeight)
    initializeJavaClass(GDGamepadTester)
    this = GDGamepadTester()
    initGDGamepadTester(this, state, player, specs, width, height, sceneWidth, sceneHeight)
    this
end


function connected(this::GDGamepadTester)
        return !AllBinary.isEmpty(AllBinary.gamepadType(this.state_pGDGamepadTester, this.player))
end


function direction(this::GDGamepadTester)
        if AllBinary.buttonHeld(this.state_pGDGamepadTester, this.player, "Right")
            return "Right"
        end
        if AllBinary.buttonHeld(this.state_pGDGamepadTester, this.player, "Left")
            return "Left"
        end
        if AllBinary.buttonHeld(this.state_pGDGamepadTester, this.player, "Down")
            return "Down"
        end
        if AllBinary.buttonHeld(this.state_pGDGamepadTester, this.player, "Up")
            return "Up"
        end
        return "Default"
end


function offset(this::GDGamepadTester, right, vertical)
        return jAs(Int32, jMath_round(jMul(staticGet_TRAVEL(GDGamepadTester), AllBinary.axisValue(this.state_pGDGamepadTester, this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")))))
end


function draw(this::GDGamepadTester, graphics::jOverloadType(:Graphics), control::jOverloadType(:Control), left, top, scale, alpha, direction)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
        scale = jAs(Float64, scale)
        alpha = jAs(Int32, alpha)
        if ("Dpad" == control.name) && !(direction == control.frame)
            return
        end
        local down::Bool = AllBinary.buttonHeld(this.state_pGDGamepadTester, this.player, control.button)
        local x::Int32 = control.x
        local y::Int32 = control.y
        local w::Int32 = staticGet_CELL(GDGamepadTester)
        local h::Int32 = staticGet_CELL(GDGamepadTester)
        if ("Cursor" == control.frame)
            local right::Bool = ("RightStick" == control.name)
            w = staticGet_MARKER(GDGamepadTester)
            h = staticGet_MARKER(GDGamepadTester)
            x += jDivide((staticGet_CELL(GDGamepadTester) - w), (2 % Int32)) + AllBinary.offset(this, right, false)
            y += jDivide((staticGet_CELL(GDGamepadTester) - h), (2 % Int32)) + AllBinary.offset(this, right, true)
        elseif ("Bar" == control.frame)
            if !down
                return
            end
            x += (14 % Int32)
            y += (90 % Int32)
            w = (72 % Int32)
            h = (6 % Int32)
        end
        local screenX::Int32 = left + jNarrow(Int32, jMath_round(Float64(x) * scale))
        local screenY::Int32 = top + jNarrow(Int32, jMath_round(Float64(y) * scale))
        local screenW::Int32 = jNarrow(Int32, jMath_round(Float64(w) * scale))
        local screenH::Int32 = jNarrow(Int32, jMath_round(Float64(h) * scale))
        if down && !("Bar" == control.frame)
            AllBinary.setColor(graphics, (0xfff7bd53 % Int32))
            AllBinary.fillRect(graphics, screenX, screenY, screenW, screenH)
        end
        if alpha == (255 % Int32) && screenW == AllBinary.getWidth(AllBinary.getSource(control.image)) && screenH == AllBinary.getHeight(AllBinary.getSource(control.image))
            AllBinary.drawImage(graphics, AllBinary.getSource(control.image), screenX, screenY, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
        else
            AllBinary.draw(control.image, graphics, screenX, screenY, (0 % Int32), screenW, screenH, (alpha << (24 % Int32)) | staticGet_WHITE(GDGamepadTester))
        end
        nothing
end


function paint(this::GDGamepadTester, graphics::jOverloadType(:Graphics), layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local alpha::Int32 = jNarrow(Int32, layer.gdObject.opacity)
        if alpha <= (0 % Int32)
            return
        end
        local availableWidth::Int32 = AllBinary.getClipWidth(graphics)
        local availableHeight::Int32 = AllBinary.getClipHeight(graphics)
        local scale::Float64 = (this.sceneWidth_pGDGamepadTester > (0 % Int32) && this.sceneHeight_pGDGamepadTester > (0 % Int32) && availableWidth > (0 % Int32) && availableHeight > (0 % Int32) ? Base.min(1.0, Base.min(jDivide(Float64(availableWidth), Float64(this.sceneWidth_pGDGamepadTester)), jDivide(Float64(availableHeight), Float64(this.sceneHeight_pGDGamepadTester)))) : (1 % Int32))
        local left::Int32 = jNarrow(Int32, jMath_round(Float64(x) * scale))
        local top::Int32 = jNarrow(Int32, jMath_round(Float64(y) * scale))
        local oldColor::Int32 = AllBinary.getColor(graphics)
        local oldFont = AllBinary.getFont(graphics)
        try
            local online::Bool = AllBinary.connected(this)
            AllBinary.setColor(graphics, (online ? (0xff404040 % Int32) : (0xff292929 % Int32)))
            AllBinary.fillRect(graphics, left, top, jNarrow(Int32, jMath_round(Float64(this.width_pGDGamepadTester) * scale)), jNarrow(Int32, jMath_round(Float64(this.height_pGDGamepadTester) * scale)))
            local direction = AllBinary.direction(this)
            for control in jIterable(this.controls_pGDGamepadTester)
                AllBinary.draw(this, graphics, control, left, top, scale, alpha, direction)
            end
            local center::Int32 = left + jNarrow(Int32, jMath_round(65.0 * scale))
            AllBinary.setColor(graphics, (online ? (0xffe4e4e4 % Int32) : (0xff989898 % Int32)))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), Base.max((12 % Int32), (jToInt32((46.0 * scale)) % Int32))))
            AllBinary.drawString(graphics, jstr("P") * jstr(this.player), center, top + (jToInt32((53.0 * scale)) % Int32), staticGet_HCENTER(Graphics) | staticGet_TOP(Graphics))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), Base.max((9 % Int32), (jToInt32((16.0 * scale)) % Int32))))
            AllBinary.drawString(graphics, (online ? "Connected" : "Disconnected"), center, top + (jToInt32((123.0 * scale)) % Int32), staticGet_HCENTER(Graphics) | staticGet_TOP(Graphics))
        finally
            AllBinary.setFont(graphics, oldFont)
            AllBinary.setColor(graphics, oldColor)
        end
        nothing
end

mutable struct Control <: JObject
    name::Any
    frame::Any
    button::Any
    x::Int32
    y::Int32
    image::Any
    Control() = new(nothing, nothing, nothing, Int32(0), Int32(0), nothing)
end


function initFieldsControl(this::Control)
        
        
        
        
        
        
    nothing
end
    

function initControl(this::Control, state::jOverloadType(:GDInstructionState), spec)
        initFieldsControl(this)
            this.name = spec[(0 % Int32) + 1]
            this.frame = spec[(1 % Int32) + 1]
            this.image = AllBinary.worldImage(state, spec[(2 % Int32) + 1])[(0 % Int32) + 1]
            this.x = jNarrow(Int32, Base.parse(Float64, spec[(3 % Int32) + 1]))
            this.y = jNarrow(Int32, Base.parse(Float64, spec[(4 % Int32) + 1]))
            if jEndsWith(this.name, "_Button")
                this.button = jSubstring(this.name, (0 % Int32), jLength(this.name) - (7 % Int32))
            elseif ("LeftTrigger" == this.name)
                this.button = "LT"
            elseif ("RightTrigger" == this.name)
                this.button = "RT"
            else
                this.button = this.name
            end
        nothing
end

function newControl(state::jOverloadType(:GDInstructionState), spec)
    initializeJavaClass(Control)
    this = Control()
    initControl(this, state, spec)
    this
end

