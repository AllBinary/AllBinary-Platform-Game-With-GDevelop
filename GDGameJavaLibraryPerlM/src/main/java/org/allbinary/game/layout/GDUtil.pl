# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

package org::allbinary::game::layout::GDUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Time::HiRes ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
    $self->{randomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
    $self->{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))->getInstance();
    $self->{gameTickDisplayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))->getInstance();
    $self->{globalsGameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelper'))->new(int(Time::HiRes::time() * 1000));
    $self->{adaptResolution} = 0 unless exists $self->{adaptResolution};
    $self->{resizeMode} = "";
    $self->{resolutionWidth} = 0 unless exists $self->{resolutionWidth};
    $self->{resolutionHeight} = 0 unless exists $self->{resolutionHeight};
    $self->{currentSceneName} = "";
    $self->{fStringMaker} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDUtil::instance;
}


sub TimeDelta {
    my ($self) = @_;
        return $self->{globalsGameTickTimeDelayHelper}->{timeDelta} * .001;
}


sub setAdaptResolution {
    my ($self, $enabled, $projectWidth, $projectHeight) = @_;
        if ($enabled && $self->{resolutionWidth} == 0) {
            $self->setResolution($projectWidth, $projectHeight);
        }
        $self->{adaptResolution} = $enabled;
}


sub setResizeMode {
    my ($self, $mode) = @_;
        $self->{resizeMode} = $mode;
}


sub mouseInsideCanvas {
    my ($self) = @_;
        my $x = $self->MouseX();
        my $y = $self->MouseY();
        return $x >= 0 && $y >= 0 && $x < $self->ScreenWidth() && $y < $self->{gameTickDisplayInfoSingleton}->getLastHeight();
}


sub setResolution {
    my ($self, $width, $height) = @_;
        if ($width > 0 && $height > 0) {
            $self->{resolutionWidth} = $width;
            $self->{resolutionHeight} = $height;
        }
}


sub resetResolution {
    my ($self) = @_;
        $self->{adaptResolution} = 0;
        $self->{resizeMode} = "";
        $self->{resolutionWidth} = 0;
        $self->{resolutionHeight} = 0;
}


sub ScreenWidth {
    my ($self) = @_;
        return $self->{gameTickDisplayInfoSingleton}->getLastWidth();
}


sub setCurrentSceneName {
    my ($self, $name) = @_;
        $self->{currentSceneName} = $name;
}


sub CurrentSceneName {
    my ($self) = @_;
        return $self->{currentSceneName};
}


sub SceneWindowWidth {
    my ($self) = @_;
        my $physical = $self->{gameTickDisplayInfoSingleton}->getLastWidth();
        my $other = $self->{gameTickDisplayInfoSingleton}->getLastHeight();
        if ($self->{adaptResolution} && $self->{resolutionHeight} > 0 && $physical > 0 && $other > 0 && (("adaptWidth" eq ($self->{resizeMode} // "\x{110000}")) || (("scaleOuter" eq ($self->{resizeMode} // "\x{110000}")) && do { use integer; $physical * $self->{resolutionHeight} } > do { use integer; $other * $self->{resolutionWidth} }))) {
            return (((((do { use integer; do { use integer; $self->{resolutionHeight} * $physical } / $other })) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return ($self->{resolutionWidth} > 0 ? $self->{resolutionWidth} : $physical);
}


sub getWindowHeightScale {
    my ($self, $designHeight) = @_;
        my $height = $self->{gameTickDisplayInfoSingleton}->getLastHeight();
        return ($height > 0 ? do { my $jl = ($height); my $jr = $designHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } : 1.0);
}


sub SceneWindowHeight {
    my ($self) = @_;
        my $physical = $self->{gameTickDisplayInfoSingleton}->getLastHeight();
        my $other = $self->{gameTickDisplayInfoSingleton}->getLastWidth();
        if ($self->{adaptResolution} && $self->{resolutionWidth} > 0 && $physical > 0 && $other > 0 && (("adaptHeight" eq ($self->{resizeMode} // "\x{110000}")) || (("scaleOuter" eq ($self->{resizeMode} // "\x{110000}")) && do { use integer; $physical * $self->{resolutionWidth} } > do { use integer; $other * $self->{resolutionHeight} }))) {
            return (((((do { use integer; do { use integer; $self->{resolutionWidth} * $physical } / $other })) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return ($self->{resolutionHeight} > 0 ? $self->{resolutionHeight} : $physical);
}


sub createTint {
    my ($self, $argb) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->createInstanceA((((($argb & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), (((($argb & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648));
}


sub RandomInRange {
    my ($self, $a, $b) = @_;
        return ((((List::Util::min($a, $b) + $self->Random_jsig_INT(((((abs((((($b - $a) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderLeft_j0 {
    my ($self) = @_;
        return (((($self->CameraX("", 0) - int($self->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderLeft_j1 {
    my ($self, $layer) = @_;
        return $self->CameraBorderLeft($layer, 0);
}


sub CameraBorderTop_j1 {
    my ($self, $layer) = @_;
        return $self->CameraBorderTop($layer, 0);
}


sub CameraBorderBottom_j1 {
    my ($self, $layer) = @_;
        return $self->CameraBorderBottom($layer, 0);
}


sub CameraZoom {
    my ($self, $layer, $camera) = @_;
        return (($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->hasCurrent() ? ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraZoom($layer) : 1.0);
}


sub CameraBorderLeft_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->CameraX($layer, $camera) - int($self->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CameraBorderLeft {
    my ($invocant, @arguments) = @_;
    return CameraBorderLeft_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraBorderLeft_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return CameraBorderLeft_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraBorderLeft takes " . scalar(@arguments) . " arguments";
}


sub CameraBorderTop_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->CameraY($layer, $camera) - int($self->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderRight_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->CameraBorderLeft($layer, $camera) + $self->SceneWindowWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderBottom_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->CameraBorderTop($layer, $camera) + $self->SceneWindowHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderTop_j0 {
    my ($self) = @_;
        return (((($self->CameraY("", 0) - int($self->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CameraBorderTop {
    my ($invocant, @arguments) = @_;
    return CameraBorderTop_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return CameraBorderTop_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return CameraBorderTop_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method CameraBorderTop takes " . scalar(@arguments) . " arguments";
}


sub CameraBorderRight_j0 {
    my ($self) = @_;
        return (((($self->CameraBorderLeft() + $self->SceneWindowWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraBorderRight_j1 {
    my ($self, $layer) = @_;
        my $width = $self->SceneWindowWidth();
        return (((($self->CameraX($layer, 0) - int($width / 2) + $width) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CameraBorderRight {
    my ($invocant, @arguments) = @_;
    return CameraBorderRight_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return CameraBorderRight_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraBorderRight_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method CameraBorderRight takes " . scalar(@arguments) . " arguments";
}


sub CameraBorderBottom_j0 {
    my ($self) = @_;
        return (((($self->CameraBorderTop() + $self->SceneWindowHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CameraBorderBottom {
    my ($invocant, @arguments) = @_;
    return CameraBorderBottom_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return CameraBorderBottom_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return CameraBorderBottom_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method CameraBorderBottom takes " . scalar(@arguments) . " arguments";
}


sub CursorX_j0 {
    my ($self) = @_;
        return (((($self->MouseX() + $self->CameraBorderLeft()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CursorY_j0 {
    my ($self) = @_;
        return (((($self->MouseY() + $self->CameraBorderTop()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CursorX_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->MouseX() + $self->CameraBorderLeft($layer, $camera)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CursorX {
    my ($invocant, @arguments) = @_;
    return CursorX_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CursorX_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CursorX takes " . scalar(@arguments) . " arguments";
}


sub CursorY_j2 {
    my ($self, $layer, $camera) = @_;
        return (((($self->MouseY() + $self->CameraBorderTop($layer, $camera)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CursorY {
    my ($invocant, @arguments) = @_;
    return CursorY_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CursorY_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CursorY takes " . scalar(@arguments) . " arguments";
}


sub Random_j1_1 {
    my ($self, $range) = @_;
        return $self->{randomFactory}->getAbsoluteNextInt((((($range + 1) & 4294967295) ^ 2147483648) - 2147483648));
}
BEGIN { *Random_jsig_INT = \&Random_j1_1; }


sub DistanceBetweenPositions {
    my ($self, $x, $y, $otherX, $otherY) = @_;
        my $dx = $otherX - $x;
        my $dy = $otherY - $y;
        return sqrt($dx * $dx + $dy * $dy);
}


sub lerp {
    my ($self, $start, $end, $fraction) = @_;
        return int(java::lang::Object::jround_long($start + ($end - $start) * $fraction));
}


sub RandomWithStep_j3_1 {
    my ($self, $min, $max, $step) = @_;
        if ($max <= $min || $step <= 0.0) {
            return $min;
        }
        my $intervals = do { my $jl = ($max - $min); my $jr = $step; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $choices = POSIX::floor($intervals + 'Math'->ulp($intervals)) + 1.0;
        return java::lang::Object::jfmin($max, $min + POSIX::floor(rand() * $choices) * $step);
}
BEGIN { *RandomWithStep_jsig_DOUBLE_DOUBLE_DOUBLE = \&RandomWithStep_j3_1; }


sub RandomWithStep_j3_2 {
    my ($self, $min, $max, $step) = @_;
        if ($max <= $min) {
            return $min;
        }
        my $stride = List::Util::max(1, $step);
        my $choices = do { use integer; do { use integer; (do { use integer; $max - $min }) / $stride } + 1 };
        if ($choices <= 2147483647) {
            return (((((do { use integer; $min + do { use integer; $self->Random_jsig_INT((((((((($choices) & 4294967295) ^ 2147483648) - 2147483648) - 1) & 4294967295) ^ 2147483648) - 2147483648)) * $stride } })) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return (((((do { use integer; $min + do { use integer; java::lang::Object::jd2l((rand() * $choices)) * $stride } })) & 4294967295) ^ 2147483648) - 2147483648);
}
BEGIN { *RandomWithStep_jsig_INT_INT_INT = \&RandomWithStep_j3_2; }

sub RandomWithStep {
    my ($invocant, @arguments) = @_;
    return RandomWithStep_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method RandomWithStep takes " . scalar(@arguments) . " arguments";
}

sub RandomWithStep_j3 {
    my ($invocant, @arguments) = @_;
    return RandomWithStep_j3_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]) && !ref($arguments[2]);
    return RandomWithStep_j3_2($invocant, @arguments);
}


sub RandomFloat {
    my ($self, $range) = @_;
        if ($range <= 0.0) {
            return 0.0;
        }
        return $self->Random_jsig_DOUBLE($range);
}


sub Random_j1_2 {
    my ($self, $range) = @_;
        return ($self->{randomFactory}->getAbsoluteNextInt(java::lang::Object::jd2i(($range * 1000.0)))) / 1000.0;
}
BEGIN { *Random_jsig_DOUBLE = \&Random_j1_2; }

sub Random {
    my ($invocant, @arguments) = @_;
    return Random_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method Random takes " . scalar(@arguments) . " arguments";
}

sub Random_j1 {
    my ($invocant, @arguments) = @_;
    return Random_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return Random_j1_2($invocant, @arguments);
}


sub RandomFloatInRange_j2_1 {
    my ($self, $min, $max) = @_;
        my $next = ($max - $min);
        my $nextF = $next * 1000.0;
        my $nextI = java::lang::Object::jround_int($nextF);
        my $random = $self->{randomFactory}->getAbsoluteNextInt($nextI);
        my $randomF = $random;
        my $result = $min + ($randomF / 1000.0);
        return $result;
}
BEGIN { *RandomFloatInRange_jsig_DOUBLE_DOUBLE = \&RandomFloatInRange_j2_1; }


sub RandomFloatInRange_j2_2 {
    my ($self, $min, $max) = @_;
        my $nextF = ($max - $min) * 1000.0;
        my $nextI = java::lang::Object::jround_int($nextF);
        my $random = $self->{randomFactory}->getAbsoluteNextInt($nextI);
        my $randomF = $random;
        my $result = $min + ($randomF / 1000.0);
        return $result;
}
BEGIN { *RandomFloatInRange_jsig_FLOAT_FLOAT = \&RandomFloatInRange_j2_2; }

sub RandomFloatInRange {
    my ($invocant, @arguments) = @_;
    return RandomFloatInRange_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method RandomFloatInRange takes " . scalar(@arguments) . " arguments";
}

sub RandomFloatInRange_j2 {
    my ($invocant, @arguments) = @_;
    return RandomFloatInRange_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return RandomFloatInRange_j2_2($invocant, @arguments);
}


sub Variable_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_INT = \&Variable_j1_1; }


sub Variable_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_FLOAT = \&Variable_j1_2; }


sub Variable_j1_3 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_DOUBLE = \&Variable_j1_3; }


sub Variable_j1_4 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_String = \&Variable_j1_4; }

sub Variable {
    my ($invocant, @arguments) = @_;
    return Variable_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method Variable takes " . scalar(@arguments) . " arguments";
}

sub Variable_j1 {
    my ($invocant, @arguments) = @_;
    return Variable_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return Variable_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return Variable_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return Variable_j1_4($invocant, @arguments);
}


sub VariableString_j1_1 {
    my ($self, $string) = @_;
        return $string;
}
BEGIN { *VariableString_jsig_String = \&VariableString_j1_1; }


sub VariableString_j1_2 {
    my ($self, $anyType) = @_;
        return java::lang::Object::jstring($anyType);
}
BEGIN { *VariableString_jsig_Object = \&VariableString_j1_2; }


sub VariableString_j1_3 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *VariableString_jsig_INT = \&VariableString_j1_3; }

sub VariableString {
    my ($invocant, @arguments) = @_;
    return VariableString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method VariableString takes " . scalar(@arguments) . " arguments";
}

sub VariableString_j1 {
    my ($invocant, @arguments) = @_;
    return VariableString_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return VariableString_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return VariableString_j1_3($invocant, @arguments);
}


sub VariableChildCount_j1_1 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *VariableChildCount_jsig_StringArray = \&VariableChildCount_j1_1; }


sub VariableChildCount_j1_2 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *VariableChildCount_jsig_INTArray = \&VariableChildCount_j1_2; }

sub VariableChildCount {
    my ($invocant, @arguments) = @_;
    return VariableChildCount_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method VariableChildCount takes " . scalar(@arguments) . " arguments";
}

sub VariableChildCount_j1 {
    my ($invocant, @arguments) = @_;
    return VariableChildCount_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return VariableChildCount_j1_2($invocant, @arguments);
}


sub GlobalVariable_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVariable_jsig_String = \&GlobalVariable_j1_1; }


sub GlobalVariable_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVariable_jsig_FLOAT = \&GlobalVariable_j1_2; }


sub GlobalVariable_j1_3 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVariable_jsig_LONG = \&GlobalVariable_j1_3; }


sub GlobalVariable_j1_4 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVariable_jsig_INT = \&GlobalVariable_j1_4; }

sub GlobalVariable {
    my ($invocant, @arguments) = @_;
    return GlobalVariable_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method GlobalVariable takes " . scalar(@arguments) . " arguments";
}

sub GlobalVariable_j1 {
    my ($invocant, @arguments) = @_;
    return GlobalVariable_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVariable_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVariable_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVariable_j1_4($invocant, @arguments);
}


sub GlobalVariableString_j1_1 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *GlobalVariableString_jsig_INT = \&GlobalVariableString_j1_1; }


sub GlobalVariableString_j1_2 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *GlobalVariableString_jsig_LONG = \&GlobalVariableString_j1_2; }


sub GlobalVariableString_j1_3 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVariableString_jsig_String = \&GlobalVariableString_j1_3; }

sub GlobalVariableString {
    my ($invocant, @arguments) = @_;
    return GlobalVariableString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method GlobalVariableString takes " . scalar(@arguments) . " arguments";
}

sub GlobalVariableString_j1 {
    my ($invocant, @arguments) = @_;
    return GlobalVariableString_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVariableString_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVariableString_j1_3($invocant, @arguments);
}


sub GlobalVariableChildCount_j1_1 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *GlobalVariableChildCount_jsig_StringArray = \&GlobalVariableChildCount_j1_1; }


sub GlobalVariableChildCount_j1_2 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *GlobalVariableChildCount_jsig_INTArray = \&GlobalVariableChildCount_j1_2; }


sub GlobalVariableChildCount_j1_3 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *GlobalVariableChildCount_jsig_LONGArray = \&GlobalVariableChildCount_j1_3; }

sub GlobalVariableChildCount {
    my ($invocant, @arguments) = @_;
    return GlobalVariableChildCount_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method GlobalVariableChildCount takes " . scalar(@arguments) . " arguments";
}

sub GlobalVariableChildCount_j1 {
    my ($invocant, @arguments) = @_;
    return GlobalVariableChildCount_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return GlobalVariableChildCount_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return GlobalVariableChildCount_j1_3($invocant, @arguments);
}


sub GlobalVarToJSON_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *GlobalVarToJSON_jsig_String = \&GlobalVarToJSON_j1_1; }


sub GlobalVarToJSON_j1_2 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *GlobalVarToJSON_jsig_INT = \&GlobalVarToJSON_j1_2; }


sub GlobalVarToJSON_j1_3 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *GlobalVarToJSON_jsig_LONG = \&GlobalVarToJSON_j1_3; }

sub GlobalVarToJSON {
    my ($invocant, @arguments) = @_;
    return GlobalVarToJSON_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method GlobalVarToJSON takes " . scalar(@arguments) . " arguments";
}

sub GlobalVarToJSON_j1 {
    my ($invocant, @arguments) = @_;
    return GlobalVarToJSON_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVarToJSON_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return GlobalVarToJSON_j1_3($invocant, @arguments);
}


sub ToJSONType {
    my ($self, $value) = @_;
        return $value->getJSONType();
}


sub ToJSON_j1_1 {
    my ($self, $value) = @_;
        return $value->toJSONAsString();
}
BEGIN { *ToJSON_jsig_GDStructure = \&ToJSON_j1_1; }


sub ToJSON_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *ToJSON_jsig_String = \&ToJSON_j1_2; }


sub ToJSON_j1_3 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *ToJSON_jsig_INT = \&ToJSON_j1_3; }


sub ToJSON_j1_4 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *ToJSON_jsig_LONG = \&ToJSON_j1_4; }

sub ToJSON {
    my ($invocant, @arguments) = @_;
    return ToJSON_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method ToJSON takes " . scalar(@arguments) . " arguments";
}

sub ToJSON_j1 {
    my ($invocant, @arguments) = @_;
    return ToJSON_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::game::configuration::persistance::GDStructure'));
    return ToJSON_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return ToJSON_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return ToJSON_j1_4($invocant, @arguments);
}


sub SceneInstancesCount {
    my ($self, $size) = @_;
        return $size;
}


sub MouseX_j0 {
    my ($self) = @_;
        return $self->{gameGlobalsFactory}->{point}->getX();
}


sub MouseY_j0 {
    my ($self) = @_;
        return $self->{gameGlobalsFactory}->{point}->getY();
}


sub MouseX_j2 {
    my ($self, $layer, $camera) = @_;
        my $zoom = (($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->hasCurrent() ? ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraZoom($layer) : 1.0);
        my $offset = (((($self->MouseX() - int($self->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        return (((($self->CameraX($layer, $camera) + int(java::lang::Object::jround_long(do { my $jl = $offset; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
}

sub MouseX {
    my ($invocant, @arguments) = @_;
    return MouseX_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return MouseX_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method MouseX takes " . scalar(@arguments) . " arguments";
}


sub MouseY_j2 {
    my ($self, $layer, $camera) = @_;
        my $zoom = (($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->hasCurrent() ? ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraZoom($layer) : 1.0);
        my $offset = (((($self->MouseY() - int($self->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        return (((($self->CameraY($layer, $camera) + int(java::lang::Object::jround_long(do { my $jl = $offset; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
}

sub MouseY {
    my ($invocant, @arguments) = @_;
    return MouseY_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return MouseY_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method MouseY takes " . scalar(@arguments) . " arguments";
}


sub CameraCenterX_j0 {
    my ($self) = @_;
        return $self->CameraX("", 0);
}


sub CameraCenterY_j0 {
    my ($self) = @_;
        return $self->CameraY("", 0);
}


sub CameraCenterX_j1 {
    my ($self, $layer) = @_;
        return $self->CameraX($layer, 0);
}


sub CameraCenterY_j1 {
    my ($self, $layer) = @_;
        return $self->CameraY($layer, 0);
}


sub CameraCenterX_j2 {
    my ($self, $layer, $camera) = @_;
        return $self->CameraX($layer, $camera);
}

sub CameraCenterX {
    my ($invocant, @arguments) = @_;
    return CameraCenterX_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraCenterX_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return CameraCenterX_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraCenterX takes " . scalar(@arguments) . " arguments";
}


sub CameraCenterY_j2 {
    my ($self, $layer, $camera) = @_;
        return $self->CameraY($layer, $camera);
}

sub CameraCenterY {
    my ($invocant, @arguments) = @_;
    return CameraCenterY_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraCenterY_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return CameraCenterY_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraCenterY takes " . scalar(@arguments) . " arguments";
}


sub CameraX_j0 {
    my ($self) = @_;
        return $self->CameraX("", 0);
}


sub CameraX_j2 {
    my ($self, $layer, $camera) = @_;
        return ((((((($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->hasCurrent() ? ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraLeft($layer) : 0)) + int($self->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub CameraX {
    my ($invocant, @arguments) = @_;
    return CameraX_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraX_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraX takes " . scalar(@arguments) . " arguments";
}


sub CameraY {
    my ($self, $layer, $camera) = @_;
        return ((((((($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->hasCurrent() ? ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraTop($layer) : 0)) + int($self->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub CameraWidth_j0 {
    my ($self) = @_;
        return $self->CameraWidth("", 0);
}


sub CameraHeight_j0 {
    my ($self) = @_;
        return $self->CameraHeight("", 0);
}


sub CameraWidth_j2 {
    my ($self, $layer, $camera) = @_;
        return $self->SceneWindowWidth();
}

sub CameraWidth {
    my ($invocant, @arguments) = @_;
    return CameraWidth_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraWidth_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraWidth takes " . scalar(@arguments) . " arguments";
}


sub CameraHeight_j2 {
    my ($self, $layer, $camera) = @_;
        return $self->SceneWindowHeight();
}

sub CameraHeight {
    my ($invocant, @arguments) = @_;
    return CameraHeight_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return CameraHeight_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method CameraHeight takes " . scalar(@arguments) . " arguments";
}


sub TimerElapsedTime {
    my ($self, $timeDelayHelper) = @_;
        return do { use integer; $timeDelayHelper->getElapsed($self->{globalsGameTickTimeDelayHelper}->{lastStartTime}) / 1000 };
}


sub GetArgumentAsNumber {
    my ($self, $value) = @_;
        return $value;
}


sub trunc {
    my ($self, $value) = @_;
        return java::lang::Object::jd2i($value);
}


sub floor_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *floor_jsig_INT = \&floor_j1_1; }


sub floor_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *floor_jsig_LONG = \&floor_j1_2; }


sub floor_j1_3 {
    my ($self, $value) = @_;
        return POSIX::floor($value);
}
BEGIN { *floor_jsig_FLOAT = \&floor_j1_3; }


sub floor_j1_4 {
    my ($self, $value) = @_;
        return java::lang::Object::jd2i(POSIX::floor($value));
}
BEGIN { *floor_jsig_DOUBLE = \&floor_j1_4; }

sub floor {
    my ($invocant, @arguments) = @_;
    return floor_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method floor takes " . scalar(@arguments) . " arguments";
}

sub floor_j1 {
    my ($invocant, @arguments) = @_;
    return floor_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return floor_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return floor_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return floor_j1_4($invocant, @arguments);
}


sub mod_j2_1 {
    my ($self, $value, $mod) = @_;
        return (java::lang::Object::jdrem($value, $mod));
}
BEGIN { *mod_jsig_DOUBLE_DOUBLE = \&mod_j2_1; }


sub mod_j2_2 {
    my ($self, $value, $mod) = @_;
        return do { use integer; $value % $mod };
}
BEGIN { *mod_jsig_INT_INT = \&mod_j2_2; }

sub mod {
    my ($invocant, @arguments) = @_;
    return mod_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method mod takes " . scalar(@arguments) . " arguments";
}

sub mod_j2 {
    my ($invocant, @arguments) = @_;
    return mod_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return mod_j2_2($invocant, @arguments);
}


sub XFromAngleAndDistance {
    my ($self, $degrees, $distance) = @_;
        return $distance * cos((($degrees) * 3.14159265358979 / 180));
}


sub YFromAngleAndDistance {
    my ($self, $degrees, $distance) = @_;
        return $distance * sin((($degrees) * 3.14159265358979 / 180));
}


sub AngleDifference {
    my ($self, $first, $second) = @_;
        return 'Math'->IEEEremainder($first - $second, 360.0);
}


sub AngleBetweenPositions {
    my ($self, $x1, $y1, $x2, $y2) = @_;
        return ((atan2($y2 - $y1, $x2 - $x1)) * 180 / 3.14159265358979);
}


sub clamp {
    my ($self, $value, $minimum, $maximum) = @_;
        return List::Util::min($maximum, List::Util::max($minimum, $value));
}


sub round_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *round_jsig_INT = \&round_j1_1; }


sub round_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *round_jsig_LONG = \&round_j1_2; }


sub round_j1_3 {
    my ($self, $value) = @_;
        return java::lang::Object::jround_long($value);
}
BEGIN { *round_jsig_DOUBLE = \&round_j1_3; }


sub round_j1_4 {
    my ($self, $value) = @_;
        return java::lang::Object::jround_int($value);
}
BEGIN { *round_jsig_FLOAT = \&round_j1_4; }

sub round {
    my ($invocant, @arguments) = @_;
    return round_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method round takes " . scalar(@arguments) . " arguments";
}

sub round_j1 {
    my ($invocant, @arguments) = @_;
    return round_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return round_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return round_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return round_j1_4($invocant, @arguments);
}


sub abs_j1_1 {
    my ($self, $value) = @_;
        return ((((abs($value)) & 4294967295) ^ 2147483648) - 2147483648);
}
BEGIN { *abs_jsig_INT = \&abs_j1_1; }


sub abs_j1_2 {
    my ($self, $value) = @_;
        return abs($value);
}
BEGIN { *abs_jsig_DOUBLE = \&abs_j1_2; }


sub abs_j1_3 {
    my ($self, $value) = @_;
        return abs($value);
}
BEGIN { *abs_jsig_FLOAT = \&abs_j1_3; }

sub abs {
    my ($invocant, @arguments) = @_;
    return abs_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method abs takes " . scalar(@arguments) . " arguments";
}

sub abs_j1 {
    my ($invocant, @arguments) = @_;
    return abs_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return abs_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return abs_j1_3($invocant, @arguments);
}


sub log2 {
    my ($self, $value) = @_;
        return log($value);
}


sub sqrt {
    my ($self, $value) = @_;
        return sqrt($value);
}


sub sin {
    my ($self, $angle) = @_;
        return sin($angle);
}


sub cos {
    my ($self, $angle) = @_;
        return cos($angle);
}


sub min_j2_1 {
    my ($self, $first, $second) = @_;
        return java::lang::Object::jfmin($first, $second);
}
BEGIN { *min_jsig_DOUBLE_DOUBLE = \&min_j2_1; }


sub max_j2_1 {
    my ($self, $first, $second) = @_;
        return java::lang::Object::jfmax($first, $second);
}
BEGIN { *max_jsig_DOUBLE_DOUBLE = \&max_j2_1; }


sub min_j2_2 {
    my ($self, $min, $max) = @_;
        return List::Util::min($min, $max);
}
BEGIN { *min_jsig_INT_INT = \&min_j2_2; }

sub min {
    my ($invocant, @arguments) = @_;
    return min_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method min takes " . scalar(@arguments) . " arguments";
}

sub min_j2 {
    my ($invocant, @arguments) = @_;
    return min_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return min_j2_2($invocant, @arguments);
}


sub max_j2_2 {
    my ($self, $min, $max) = @_;
        return List::Util::max($min, $max);
}
BEGIN { *max_jsig_INT_INT = \&max_j2_2; }

sub max {
    my ($invocant, @arguments) = @_;
    return max_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method max takes " . scalar(@arguments) . " arguments";
}

sub max_j2 {
    my ($invocant, @arguments) = @_;
    return max_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return max_j2_2($invocant, @arguments);
}


sub ceil {
    my ($self, $value) = @_;
        return java::lang::Object::jd2i(POSIX::ceil($value));
}


sub ToRad {
    my ($self, $angdeg) = @_;
        return $angdeg;
}


sub Time {
    my ($self, $field) = @_;
        my $now = 'java::util::Date'->new();
        for my $switch_value ($field) {
            my $switch_start = 9;
                $switch_start = 0 if $switch_value eq "timestamp";
                $switch_start = 1 if $switch_value eq "hour";
                $switch_start = 2 if $switch_value eq "min";
                $switch_start = 3 if $switch_value eq "sec";
                $switch_start = 4 if $switch_value eq "mday";
                $switch_start = 5 if $switch_value eq "mon";
                $switch_start = 6 if $switch_value eq "year";
                $switch_start = 7 if $switch_value eq "wday";
                $switch_start = 8 if $switch_value eq "yday";
            if ($switch_start <= 0) {
                return $now->getTime();
            }
            if ($switch_start <= 1) {
                return $now->getHours();
            }
            if ($switch_start <= 2) {
                return $now->getMinutes();
            }
            if ($switch_start <= 3) {
                return $now->getSeconds();
            }
            if ($switch_start <= 4) {
                return $now->getDate();
            }
            if ($switch_start <= 5) {
                return $now->getMonth();
            }
            if ($switch_start <= 6) {
                return $now->getYear();
            }
            if ($switch_start <= 7) {
                return $now->getDay();
            }
            if ($switch_start <= 8) {
                return do { use integer; (do { use integer; $now->getTime() - 'java::util::Date'->new($now->getYear(), 0, 0)->getTime() }) / 86400000 };
            }
            if ($switch_start <= 9) {
                return 0;
            }
        }
}


sub TimeFromStart {
    my ($self) = @_;
        return do { use integer; $self->{globalsGameTickTimeDelayHelper}->getTimeFromStart() / 100 };
}


sub NewLine {
    my ($self) = @_;
        return $self->{commonSeps}->{NEW_LINE};
}


sub LastTouchId {
    my ($self) = @_;
        return 0;
}


sub LastEndedTouchId {
    my ($self) = @_;
        return 0;
}


sub StartedTouchCount {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->startedTouches();
}


sub StartedTouchId {
    my ($self, $index) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->startedId($index);
}


sub TouchX_j1 {
    my ($self, $touchId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->touchCoordinate($touchId, 1);
}


sub TouchY_j1 {
    my ($self, $touchId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->touchCoordinate($touchId, 0);
}


sub TouchX_j3 {
    my ($self, $touchId, $name, $unknown) = @_;
        return (((($self->TouchX($touchId) + ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraLeft($name)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub TouchX {
    my ($invocant, @arguments) = @_;
    return TouchX_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return TouchX_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method TouchX takes " . scalar(@arguments) . " arguments";
}


sub TouchY_j3 {
    my ($self, $touchId, $name, $unknown) = @_;
        return (((($self->TouchY($touchId) + ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneGlobals'))->current()->{instructions}->cameraTop($name)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub TouchY {
    my ($invocant, @arguments) = @_;
    return TouchY_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return TouchY_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method TouchY takes " . scalar(@arguments) . " arguments";
}


sub ToNumber {
    my ($self, $string) = @_;
        return ($string + 0);
}


sub StrLength {
    my ($self, $string) = @_;
        return length($string);
}


sub StrFind {
    my ($self, $string, $key) = @_;
        return ((((index($string, $key)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub StrReplaceAll {
    my ($self, $string, $find, $replace) = @_;
        return join($replace, split(quotemeta($find), $string, -1));
}


sub SubStr {
    my ($self, $string, $startIndex, $endIndex) = @_;
        return (($startIndex) >= 0 && ($endIndex) <= length($string) && ($startIndex) <= ($endIndex) ? substr($string, ($startIndex), ($endIndex) - ($startIndex)) : java::lang::Object::jsubstring($string, ($startIndex), ($endIndex)));
}


sub ToString_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *ToString_jsig_String = \&ToString_j1_1; }


sub ToString_j1_2 {
    my ($self, $value) = @_;
        if ($self->abs_jsig_INT($value) > 499) {
            return ("" . ($value));
        } else {
            return $self->{smallIntegerSingletonFactory}->getString($value);
        }
}
BEGIN { *ToString_jsig_INT = \&ToString_j1_2; }


sub ToString_j1_3 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *ToString_jsig_LONG = \&ToString_j1_3; }


sub LargeNumberToString_j1_1 {
    my ($self, $value) = @_;
        return ("" . ($value));
}
BEGIN { *LargeNumberToString_jsig_LONG = \&LargeNumberToString_j1_1; }


sub LargeNumberToString_j1_2 {
    my ($self, $value) = @_;
        return ("" . (java::lang::Object::jd2l($value)));
}
BEGIN { *LargeNumberToString_jsig_FLOAT = \&LargeNumberToString_j1_2; }

sub LargeNumberToString {
    my ($invocant, @arguments) = @_;
    return LargeNumberToString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method LargeNumberToString takes " . scalar(@arguments) . " arguments";
}

sub LargeNumberToString_j1 {
    my ($invocant, @arguments) = @_;
    return LargeNumberToString_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return LargeNumberToString_j1_2($invocant, @arguments);
}


sub ToString_j1_4 {
    my ($self, $value) = @_;
        $self->{fStringMaker}->delete(0, java::lang::Object::jstring_call($self->{fStringMaker}, 'length'));
        return java::lang::Object::jstring($self->{fStringMaker}->appendfloat($value));
}
BEGIN { *ToString_jsig_FLOAT = \&ToString_j1_4; }

sub ToString {
    my ($invocant, @arguments) = @_;
    return ToString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method ToString takes " . scalar(@arguments) . " arguments";
}

sub ToString_j1 {
    my ($invocant, @arguments) = @_;
    return ToString_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return ToString_j1_2($invocant, @arguments) if 1 && !ref($arguments[0]);
    return ToString_j1_3($invocant, @arguments) if 1 && !ref($arguments[0]);
    return ToString_j1_4($invocant, @arguments);
}


sub ToNotString {
    my ($self, $value) = @_;
        return $value;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Date ();
# lazy: use org::allbinary::game::canvas::GDSceneGlobals ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use java::lang::System ();

1;

