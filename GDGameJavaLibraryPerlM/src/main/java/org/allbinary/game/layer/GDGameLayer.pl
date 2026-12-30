#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::layer::GDGameLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use Time::HiRes ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer';

our $HACK_ANIMATION_NAME = "ttack";
our $NO_TILE_SURFACES = [(0) x (0)];
our $NO_WORLD_IMAGE = [(undef) x (0)];
tie our $SHARED_FRAME_FACTORY, 'java::lang::LazyStatic', sub { [($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimationFactory'))->getFactoryInstance()] };
our $NO_EMITTERS = [(undef) x (0)];
our $MAX_ANDROID_SPRITE_EDGE = 2048;

sub _init_fields {
    my ($self) = @_;
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
    $self->{scaleFactorFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::ScaleFactorFactory'} // java::lang::Object::jload('org::allbinary::logic::math::ScaleFactorFactory'))->getInstance();
    $self->{SCALE_FACTOR} = $self->{scaleFactorFactory}->{DEFAULT_SCALE_FACTOR};
    $self->{SCALE_FACTOR2} = (((($self->{SCALE_FACTOR} * 2) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{quarterWidth} = (((((do { use integer; $self->getHalfWidth() >> 1 }) - 1) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{quarterHeight} = (((((do { use integer; $self->getHalfHeight() >> 1 }) - 1) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{combatBaseBehaviorP} = undef unless exists $self->{combatBaseBehaviorP};
    $self->{initIndexedAnimationInterfaceArrayP} = undef unless exists $self->{initIndexedAnimationInterfaceArrayP};
    $self->{indexedAnimationInterfaceArrayP} = ($org::allbinary::animation::NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY // java::lang::Object::jstatic('org::allbinary::animation::NullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_ARRAY'));
    $self->{resetAnimationBehavior} = undef unless exists $self->{resetAnimationBehavior};
    $self->{velocityInterface} = undef unless exists $self->{velocityInterface};
    $self->{realX} = 0 unless exists $self->{realX};
    $self->{realY} = 0 unless exists $self->{realY};
    $self->{dimensionalBehavior} = undef unless exists $self->{dimensionalBehavior};
    $self->{gameLayerList} = undef unless exists $self->{gameLayerList};
    $self->{gameLayerDestroyedList} = undef unless exists $self->{gameLayerDestroyedList};
    $self->{behaviorList} = undef unless exists $self->{behaviorList};
    $self->{rectangleArrayOfArrays} = undef unless exists $self->{rectangleArrayOfArrays};
    $self->{linkedGDGameLayerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{tileSurfaces} = $org::allbinary::game::layer::GDGameLayer::NO_TILE_SURFACES;
    $self->{spriteMask} = $self;
    $self->{maskSource} = 0 unless exists $self->{maskSource};
    $self->{assignment} = 0 unless exists $self->{assignment};
    $self->{maskAssignment} = 0 unless exists $self->{maskAssignment};
    $self->{bitmapText} = ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY'));
    $self->{rectanglePath} = ($org::allbinary::game::layer::GDRectanglePath::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDRectanglePath', 'EMPTY'));
    $self->{strokeSurface} = ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY'));
    $self->{abilities} = ($org::allbinary::game::layer::GDAbilityBar::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDAbilityBar', 'EMPTY'));
    $self->{score} = 0.0 unless exists $self->{score};
    $self->{viewControl} = ($org::allbinary::game::layer::GDViewControl::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDViewControl', 'EMPTY'));
    $self->{field} = ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY'));
    $self->{fieldMask} = ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY'));
    $self->{barMaximum} = 0 unless exists $self->{barMaximum};
    $self->{barValue} = 0.0 unless exists $self->{barValue};
    $self->{scrollView} = ($org::allbinary::game::layer::GDScrollView::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDScrollView', 'EMPTY'));
    $self->{buttonEffect} = ($org::allbinary::game::layer::GDButtonEffect::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDButtonEffect', 'EMPTY'));
    $self->{styledText} = ($org::allbinary::game::layer::GDRichText::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDRichText', 'NONE'));
    $self->{pathOverlay} = ($org::allbinary::game::canvas::GDPathMotion::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDPathMotion', 'EMPTY'));
    $self->{emitters} = $org::allbinary::game::layer::GDGameLayer::NO_EMITTERS;
    $self->{tiledImage} = 0 unless exists $self->{tiledImage};
    $self->{mirrored} = 0 unless exists $self->{mirrored};
    $self->{unitWidth} = 0 unless exists $self->{unitWidth};
    $self->{fullWidth} = 0 unless exists $self->{fullWidth};
    $self->{panelMargins} = [(0) x (0)];
    $self->{panelTiled} = 0 unless exists $self->{panelTiled};
    $self->{textureOffsetX} = 0.0 unless exists $self->{textureOffsetX};
    $self->{textureOffsetY} = 0.0 unless exists $self->{textureOffsetY};
    $self->{worldImage} = $org::allbinary::game::layer::GDGameLayer::NO_WORLD_IMAGE;
    $self->{recolorizer} = ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY'));
    $self->{skeleton} = ($org::allbinary::game::layer::GDSkeletalSprite::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDSkeletalSprite', 'EMPTY'));
    $self->{tiledScene} = ($org::allbinary::game::layer::GDTiledScene::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDTiledScene', 'EMPTY'));
    $self->{grid} = ($org::allbinary::game::layer::GDMutableGrid::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMutableGrid', 'EMPTY'));
    $self->{pathFrame} = 0 unless exists $self->{pathFrame};
    $self->{pathOriginX} = 0.0 unless exists $self->{pathOriginX};
    $self->{pathOriginY} = 0.0 unless exists $self->{pathOriginY};
    $self->{hasPathBox} = 0 unless exists $self->{hasPathBox};
    $self->{pathLeft} = 0.0 unless exists $self->{pathLeft};
    $self->{pathTop} = 0.0 unless exists $self->{pathTop};
    $self->{pathRight} = 0.0 unless exists $self->{pathRight};
    $self->{pathBottom} = 0.0 unless exists $self->{pathBottom};
    $self->{sliderAngle} = 0 unless exists $self->{sliderAngle};
    $self->{viewOriginX} = 0 unless exists $self->{viewOriginX};
    $self->{renderView} = ($org::allbinary::game::layer::GDRenderView::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDRenderView', 'EMPTY'));
    $self->{lightMap} = ($org::allbinary::game::layer::GDLightMap::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'NONE'));
    $self->{selector} = ($org::allbinary::game::layer::GDLevelSelector::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLevelSelector', 'NONE'));
    $self->{minimap} = ($org::allbinary::game::layer::GDMinimap::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDMinimap', 'NONE'));
    $self->{chatBubble} = ($org::allbinary::game::layer::GDChatBubble::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDChatBubble', 'NONE'));
    $self->{viewOriginY} = 0 unless exists $self->{viewOriginY};
    $self->{viewZoom} = 1.0;
    $self->{spriteRasterWidth} = 0 unless exists $self->{spriteRasterWidth};
    $self->{spriteRasterHeight} = 0 unless exists $self->{spriteRasterHeight};
    $self->{projectWidth} = 0 unless exists $self->{projectWidth};
    $self->{titleMenu} = ($org::allbinary::game::canvas::GDTitleMenu::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDTitleMenu', 'EMPTY'));
    $self->{upgradePicker} = ($org::allbinary::game::canvas::GDUpgradePicker::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDUpgradePicker', 'EMPTY'));
    $self->{gamepadTester} = ($org::allbinary::game::canvas::GDGamepadTester::NONE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGamepadTester', 'NONE'));
    $self->{weaponHud} = ($org::allbinary::game::canvas::GDWeaponHud::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDWeaponHud', 'EMPTY'));
    $self->{characterSelector} = ($org::allbinary::game::canvas::GDCharacterSelector::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDCharacterSelector', 'EMPTY'));
    $self->{questPanel} = do { my $jowner = 'org::allbinary::game::canvas::GDQuestUI'; java::lang::Object::jload($jowner); $jowner =~ s/[^:]+\z/Panel/; java::lang::Object::jstatic($jowner, 'EMPTY') };
    $self->{gameOverDialog} = ($org::allbinary::game::canvas::GDGameOverDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameOverDialog', 'EMPTY'));
    $self->{dialogueBox} = ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY'));
    $self->{transition} = ($org::allbinary::game::canvas::GDFlashTransition::NONE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDFlashTransition', 'NONE'));
    $self->{dialog} = ($org::allbinary::game::canvas::GDSettingsDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'EMPTY'));
    $self->{shop} = ($org::allbinary::game::canvas::GDShopDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDShopDialog', 'EMPTY'));
    $self->{floatingLabel} = "";
    $self->{sceneLayerVisible} = 1;
    $self->{gdObject} = undef unless exists $self->{gdObject};
    $self->{primitiveDrawing} = undef unless exists $self->{primitiveDrawing};
    $self->{scalableProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::ScalableBaseProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::ScalableBaseProcessor'))->getInstance();
    $self->{moveProcessor} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::MoveProcessor'->new($self) };
    $self->{processor} = $self->{moveProcessor};
    $self->{velocityBehavior} = ($org::allbinary::game::physics::velocity::DragVelocityBehavior::instance // java::lang::Object::jstatic('org::allbinary::game::physics::velocity::DragVelocityBehavior', 'instance'));
    $self->{centeredTextBox} = 0 unless exists $self->{centeredTextBox};
    $self->{textChangeListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::GDTextChangeListener'->new($self) };
    $self->{placementX} = 0 unless exists $self->{placementX};
    $self->{placementY} = 0 unless exists $self->{placementY};
    $self->{hasPlacement} = 0 unless exists $self->{hasPlacement};
    $self->{timedAnimation} = -1;
    $self->{animationPaused} = 0 unless exists $self->{animationPaused};
    $self->{pausedFrame} = 0 unless exists $self->{pausedFrame};
    $self->{singleFrameElapsed} = 0 unless exists $self->{singleFrameElapsed};
    $self->{singleFrameDuration} = 0 unless exists $self->{singleFrameDuration};
    $self->{textEntryActive} = 0 unless exists $self->{textEntryActive};
    $self->{textEntryValue} = "";
}


sub clipToSprite {
    my ($self, $source, $anchorX, $anchorY) = @_;
    return $self->SUPER::clipToSprite(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::clipToSprite');
        if (java::lang::Object::jsame($source, $self)
            ) {
            return;
        }
        $self->{spriteMask} = $source;
        $self->{maskAssignment} = $source->{assignment};
        $source->{maskSource} = 1;
        $source->{gdObject}->{maskAnchorX} = $anchorX;
        $source->{gdObject}->{maskAnchorY} = $anchorY;
}


sub initPathDrawing_j4 {
    my ($self, $absolute, $fill, $outline, $thickness) = @_;
        $self->initPathDrawing($absolute, $fill, $outline, $thickness, 1);
}


sub initPathDrawing_j5 {
    my ($self, $absolute, $fill, $outline, $thickness, $clearBetweenFrames) = @_;
        my $drawing = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDPrimitiveDrawing'} // java::lang::Object::jload('org::allbinary::game::layer::GDPrimitiveDrawing'))->new();
        $drawing->{clearBetweenFrames} = $clearBetweenFrames;
        $drawing->{absolute} = $absolute;
        $drawing->color(1, $fill);
        $drawing->color(0, $outline);
        $drawing->{outlineSize} = $thickness;
        $self->{primitiveDrawing} = $drawing;
}

sub initPathDrawing {
    my ($invocant, @arguments) = @_;
    return initPathDrawing_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return initPathDrawing_j5($invocant, @arguments) if scalar(@arguments) == 5;
    return $invocant->SUPER::initPathDrawing(@arguments) if __PACKAGE__->can('SUPER::initPathDrawing');
    die "No method initPathDrawing takes " . scalar(@arguments) . " arguments";
}


sub initRectanglePath {
    my ($self, $width, $height, $horizontal, $vertical, $clockwise, $corner, $easing) = @_;
    return $self->SUPER::initRectanglePath(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::initRectanglePath');
        $self->{rectanglePath} = 'org::allbinary::game::layer::GDRectanglePath'->new($self, $width, $height, $horizontal, $vertical, $clockwise, $corner, $easing);
}


# throws Exception
sub rectangleCoordinate {
    my ($class, $owners, $property) = @_;
        if ($owners->size() == 0) {
            return 0;
        }
        my $owner = $owners->get(0);
        return int(java::lang::Object::jround_long($owner->{rectanglePath}->value($property)));
}


# throws Exception
sub initAbilityBar {
    my ($self, $atlas, $names, $width, $height, $x, $y, $size, $spacing, $vertical, $keys) = @_;
    return $self->SUPER::initAbilityBar(@_[1..$#_]) if (@_ != 11) && __PACKAGE__->can('SUPER::initAbilityBar');
        $self->{abilities} = 'org::allbinary::game::layer::GDAbilityBar'->new($atlas, $names, $width, $height, $x, $y, $size, $spacing, $vertical, $keys);
        $self->{gdObject}->updateSize($width, $height);
        $self->setWidth($width);
        $self->setHeight($height);
}


sub control {
    my ($self) = @_;
    return $self->SUPER::control(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::control');
        if (java::lang::Object::jsame($self->{viewControl}, ($org::allbinary::game::layer::GDViewControl::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDViewControl', 'EMPTY')))
            ) {
            $self->{viewControl} = 'org::allbinary::game::layer::GDViewControl'->new();
        }
        return $self->{viewControl};
}


sub initField {
    my ($self, $width, $height, $cellWidth, $cellHeight) = @_;
    return $self->SUPER::initField(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::initField');
        $self->{field} = 'org::allbinary::game::layer::GDMarchingField'->new($width, $height, $cellWidth, $cellHeight);
}


# throws Exception
sub initResourceBar {
    my ($self, $maximum, $value) = @_;
    return $self->SUPER::initResourceBar(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::initResourceBar');
        $self->{barMaximum} = $maximum;
        $self->setBarValue($value);
}


sub barValue {
    my ($self) = @_;
    return $self->SUPER::barValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::barValue');
        return $self->{barValue};
}


# throws Exception
sub setBarValue {
    my ($self, $value) = @_;
    return $self->SUPER::setBarValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBarValue');
        $self->{barValue} = java::lang::Object::jfmax(0, java::lang::Object::jfmin($value, $self->{barMaximum}));
        my $frame = int(java::lang::Object::jround_long($self->{barValue}));
        if ($self->{gdObject}->setAnimationByIndex($frame)) {
            $self->resetAnimation();
        }
}


sub score {
    my ($self) = @_;
    return $self->SUPER::score(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::score');
        return $self->{score};
}


sub setScore {
    my ($self, $value) = @_;
    return $self->SUPER::setScore(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setScore');
        $self->{score} = $value;
        $self->{bitmapText}->setText("\@" . ((($value == java::lang::Object::jd2l($value) ? ("" . (java::lang::Object::jd2l($value))) : ("" . (java::lang::Object::jdouble_text($value))))) // 'null'));
}


# throws Exception
sub initScore {
    my ($self, $asset, $metrics, $width, $height, $rgb, $value) = @_;
    return $self->SUPER::initScore(@_[1..$#_]) if (@_ != 7) && __PACKAGE__->can('SUPER::initScore');
        $self->initBitmapText($asset, $metrics, 1.0, 0, 0xffffff, "");
        $self->{bitmapText}->colorGlyphs("0123456789-.", $rgb);
        $self->{gdObject}->updateSize($width, $height);
        $self->setWidth($width);
        $self->setHeight($height);
        $self->setScore($value);
}


# throws Exception
sub initScrollView {
    my ($self, $asset, $width, $height, $track, $thumb) = @_;
    return $self->SUPER::initScrollView(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::initScrollView');
        $self->{scrollView} = 'org::allbinary::game::layer::GDScrollView'->new($asset, $width, $height, $track, $thumb);
        $self->{gdObject}->updateSize($width, $height);
        $self->setWidth($width);
        $self->setHeight($height);
}


sub textStyle {
    my ($self) = @_;
    return $self->SUPER::textStyle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::textStyle');
        if (java::lang::Object::jsame($self->{styledText}, ($org::allbinary::game::layer::GDRichText::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDRichText', 'NONE')))
            ) {
            $self->{styledText} = 'org::allbinary::game::layer::GDRichText'->new();
        }
        return $self->{styledText};
}


sub setTextGeometry {
    my ($self, $width, $height) = @_;
    return $self->SUPER::setTextGeometry(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setTextGeometry');
        $self->{gdObject}->updateSize($width, $height);
        $self->setWidth($width);
        $self->setHeight($height);
}


# throws Exception
sub initBitmapText {
    my ($self, $image, $metrics, $scale, $wrap, $tint, $initial) = @_;
    return $self->SUPER::initBitmapText(@_[1..$#_]) if (@_ != 7) && __PACKAGE__->can('SUPER::initBitmapText');
        if (java::lang::Object::jsame($self->{bitmapText}, ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY')))
            ) {
            $self->{bitmapText} = 'org::allbinary::game::layer::GDBitmapText'->new($image, $metrics, $scale, $wrap, $tint, $initial);
        }
}


# throws Exception
sub reflect {
    my ($self, $source, $x, $y, $opacity) = @_;
    return $self->SUPER::reflect(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::reflect');
        $self->{mirrored} = 1;
        my $original = $source->{gdObject};
        $self->{gdObject}->{zOrder} = (((($original->{zOrder} - 1) & 4294967295) ^ 2147483648) - 2147483648);
        $self->setPosition($x, $y, $self->{gdObject}->{zOrder});
        do { my $jo = $self->{gdObject}; $jo->{opacity} = List::Util::max(0, List::Util::min(255, $opacity)) };
        $self->{gdObject}->{scaleX} = $original->{scaleX};
        if ($original->{animation} < scalar(@{$self->{initIndexedAnimationInterfaceArrayP}})) {
            $self->{gdObject}->{animation} = $original->{animation};
            $self->{initIndexedAnimationInterfaceArrayP}->[$original->{animation}]->setFrame($source->{initIndexedAnimationInterfaceArrayP}->[$original->{animation}]->getFrame());
        }
        $self->{gdObject}->setAngle(((int(-$original->Angle()) + 32768) % 65536 - 32768), $self);
        $self->updateGDObject(0);
}


sub configureUnits {
    my ($self, $unitWidth, $width, $height) = @_;
    return $self->SUPER::configureUnits(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::configureUnits');
        if ($self->{unitWidth} == 0) {
            $self->{unitWidth} = $unitWidth;
            $self->{fullWidth} = $width;
            $self->{gdObject}->updateSize($width, $height);
        }
}


sub setUnits {
    my ($self, $value) = @_;
    return $self->SUPER::setUnits(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUnits');
        if ($self->{unitWidth} > 0) {
            $self->{gdObject}->updateSize(java::lang::Object::jd2i(java::lang::Object::jfmax(0, java::lang::Object::jfmin($self->{fullWidth}, $value * $self->{unitWidth}))), $self->{gdObject}->{height});
        }
}


sub configurePanel {
    my ($self, $left, $top, $right, $bottom, $tiled) = @_;
    return $self->SUPER::configurePanel(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::configurePanel');
        if (scalar(@{$self->{panelMargins}}) == 0) {
            $self->{panelMargins} = [$left, $top, $right, $bottom];
            $self->{panelTiled} = $tiled;
        }
}


# throws Exception
sub initGrid {
    my ($self, $image, $atlas, $columns, $rows, $size, $cells, $solid) = @_;
    return $self->SUPER::initGrid(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::initGrid');
        $self->{worldImage} = [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_1($image)];
        $self->{grid} = 'org::allbinary::game::layer::GDMutableGrid'->new($self, $atlas, $columns, $rows, $size, $cells, $solid);
}


# throws Exception
sub initTiledScene {
    my ($self, $image, $map, $mode, $index, $fps, $speed) = @_;
    return $self->SUPER::initTiledScene(@_[1..$#_]) if (@_ != 7) && __PACKAGE__->can('SUPER::initTiledScene');
        $self->{worldImage} = [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_1($image)];
        $self->{tiledScene} = 'org::allbinary::game::layer::GDTiledScene'->new($map, $mode, $index, $fps, $speed);
}


sub pathBox {
    my ($self, $x1, $y1, $x2, $y2) = @_;
    return $self->SUPER::pathBox(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::pathBox');
        my $sx = abs($self->{gdObject}->{scaleX});
        my $sy = abs($self->{gdObject}->{scaleY});
        $self->{pathLeft} = (List::Util::min($x1, $x2) - $self->{pathOriginX}) * $sx;
        $self->{pathTop} = (List::Util::min($y1, $y2) - $self->{pathOriginY}) * $sy;
        $self->{pathRight} = (List::Util::max($x1, $x2) - $self->{pathOriginX}) * $sx;
        $self->{pathBottom} = (List::Util::max($y1, $y2) - $self->{pathOriginY}) * $sy;
        $self->{hasPathBox} = 1;
}


sub hasPathBox {
    my ($self) = @_;
    return $self->SUPER::hasPathBox(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasPathBox');
        return $self->{hasPathBox} && $self->{gdObject}->Angle() == 0;
}


sub pathContact {
    my ($self, $other) = @_;
    return $self->SUPER::pathContact(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pathContact');
        return $self->getXP() + $self->{pathRight} >= $other->getXP() + $other->{pathLeft} && $other->getXP() + $other->{pathRight} >= $self->getXP() + $self->{pathLeft} && $self->getYP() + $self->{pathBottom} >= $other->getYP() + $other->{pathTop} && $other->getYP() + $other->{pathBottom} >= $self->getYP() + $self->{pathTop};
}


sub hasPathOrigin {
    my ($self) = @_;
    return $self->SUPER::hasPathOrigin(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasPathOrigin');
        return $self->{pathFrame} && ($self->{pathOriginX} != 0.0 || $self->{pathOriginY} != 0.0);
}


sub spriteOriginX {
    my ($self) = @_;
    return $self->SUPER::spriteOriginX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::spriteOriginX');
        return int(java::lang::Object::jround_long($self->{pathOriginX} * abs($self->{gdObject}->{scaleX})));
}


sub spriteOriginY {
    my ($self) = @_;
    return $self->SUPER::spriteOriginY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::spriteOriginY');
        return int(java::lang::Object::jround_long($self->{pathOriginY} * abs($self->{gdObject}->{scaleY})));
}


sub pathContains {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pathContains(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pathContains');
        my $sx = abs($self->{gdObject}->{scaleX});
        my $sy = abs($self->{gdObject}->{scaleY});
        my $dx = (((($x - $self->getXP()) & 4294967295) ^ 2147483648) - 2147483648) + $self->{pathOriginX} * $sx;
        my $dy = (((($y - $self->getYP()) & 4294967295) ^ 2147483648) - 2147483648) + $self->{pathOriginY} * $sy;
        return $dx >= 0.0 && $dx < $self->{gdObject}->{width} * $sx && $dy >= 0.0 && $dy < $self->{gdObject}->{height} * $sy;
}


sub pathFrame {
    my ($self, $frame, $originX, $originY) = @_;
    return $self->SUPER::pathFrame(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::pathFrame');
        $self->{hasPathBox} = 0;
        $self->{worldImage} = $frame;
        $self->{pathFrame} = 1;
        $self->{pathOriginX} = $originX;
        $self->{pathOriginY} = $originY;
}


sub setSliderAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::setSliderAngle(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSliderAngle');
        $self->{sliderAngle} = (($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance()->supportsSliderRotation() ? $angle : 0);
}


sub sliderCoordinate {
    my ($self, $x, $y, $horizontal) = @_;
    return $self->SUPER::sliderCoordinate(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::sliderCoordinate');
        if ($self->{sliderAngle} == 0) {
            return ($horizontal ? $x : $y);
        }
        my $centerX = ((((($self->getXP() + $self->getX2()) & 4294967295) ^ 2147483648) - 2147483648)) * 0.5;
        my $centerY = ((((($self->getYP() + $self->getY2()) & 4294967295) ^ 2147483648) - 2147483648)) * 0.5;
        my $angle = (($self->{sliderAngle}) * 3.14159265358979 / 180);
        my $dx = $x - $centerX;
        my $dy = $y - $centerY;
        return int(java::lang::Object::jround_long(($horizontal ? $centerX + $dx * cos($angle) + $dy * sin($angle) : $centerY - $dx * sin($angle) + $dy * cos($angle))));
}


# throws Exception
sub initSelector {
    my ($self, $resource, $total, $unlocked, $showStars, $positions) = @_;
    return $self->SUPER::initSelector(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::initSelector');
        if (java::lang::Object::jsame($self->{selector}, ($org::allbinary::game::layer::GDLevelSelector::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLevelSelector', 'NONE')))
            ) {
            $self->{selector} = 'org::allbinary::game::layer::GDLevelSelector'->new($resource, $total, $unlocked, $showStars, $positions);
        }
}


sub beginMap {
    my ($self, $follow, $round, $rotate, $padding, $range, $speed, $left, $top, $areaWidth, $areaHeight, $shiftX, $shiftY, $elapsed) = @_;
    return $self->SUPER::beginMap(@_[1..$#_]) if (@_ != 14) && __PACKAGE__->can('SUPER::beginMap');
        if (java::lang::Object::jsame($self->{minimap}, ($org::allbinary::game::layer::GDMinimap::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDMinimap', 'NONE')))
            ) {
            $self->{minimap} = 'org::allbinary::game::layer::GDMinimap'->new();
        }
        $self->{minimap}->begin($self, $follow, $round, $rotate, $padding, $range, $speed, $left, $top, $areaWidth, $areaHeight, $shiftX, $shiftY, $elapsed);
}


sub configureCharacterSelector {
    my ($self, $labels, $bounds, $animations) = @_;
    return $self->SUPER::configureCharacterSelector(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::configureCharacterSelector');
        $self->{gdObject}->updateSize($bounds->[0], $bounds->[1]);
        $self->updateSize();
        $self->{characterSelector} = 'org::allbinary::game::canvas::GDCharacterSelector'->new($labels, $bounds, $animations);
}


sub configureWeaponHud {
    my ($self, $width, $height, $hotkeys) = @_;
    return $self->SUPER::configureWeaponHud(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::configureWeaponHud');
        $self->{gdObject}->{width} = $width;
        $self->{gdObject}->{height} = $height;
        $self->{weaponHud} = 'org::allbinary::game::canvas::GDWeaponHud'->new($width, $height, $hotkeys);
}


sub configureUpgradePicker {
    my ($self, $title, $subtitle, $rerollText, $rerolls, $spacing, $pause, $darken, $escape) = @_;
    return $self->SUPER::configureUpgradePicker(@_[1..$#_]) if (@_ != 9) && __PACKAGE__->can('SUPER::configureUpgradePicker');
        $self->{upgradePicker} = 'org::allbinary::game::canvas::GDUpgradePicker'->new($title, $subtitle, $rerollText, $rerolls, $spacing, $pause, $darken, $escape);
}


sub configureCenteredText {
    my ($self, $width, $height) = @_;
    return $self->SUPER::configureCenteredText(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::configureCenteredText');
        $self->{centeredTextBox} = 1;
        $self->{gdObject}->{width} = $width;
        $self->{gdObject}->{height} = $height;
        $self->updateSize();
}


sub hitTop {
    my ($self) = @_;
    return $self->SUPER::hitTop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hitTop');
        return (((($self->getYP() - (($self->{centeredTextBox} ? int($self->{gdObject}->{height} / 2) : 0))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub hitBottom {
    my ($self) = @_;
    return $self->SUPER::hitBottom(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hitBottom');
        return (((($self->getY2() - (($self->{centeredTextBox} ? int($self->{gdObject}->{height} / 2) : 0))) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub configureTextBackdrop {
    my ($self, $resource) = @_;
    return $self->SUPER::configureTextBackdrop(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::configureTextBackdrop');
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance()->textBackdrop($self, $resource);
}


sub new {
    my ($class, $primitiveDrawing, $gameLayerList, $gameLayerDestroyedList, $behaviorList, $velocityInterface, $remoteInfo, $groupInterface, $gdName, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, $viewPosition, $gdObject, $animationBehavior, $rotationAdjustment) = @_;
    @{$java::lang::Object::jpre{$class}}{'SCALE_FACTOR', 'SCALE_FACTOR2', 'quarterWidth', 'quarterHeight', 'realX', 'realY', 'maskSource', 'assignment', 'maskAssignment', 'score', 'barMaximum', 'barValue', 'tiledImage', 'mirrored', 'unitWidth', 'fullWidth', 'panelTiled', 'textureOffsetX', 'textureOffsetY', 'pathFrame', 'pathOriginX', 'pathOriginY', 'hasPathBox', 'pathLeft', 'pathTop', 'pathRight', 'pathBottom', 'sliderAngle', 'viewOriginX', 'viewOriginY', 'viewZoom', 'spriteRasterWidth', 'spriteRasterHeight', 'projectWidth', 'sceneLayerVisible', 'centeredTextBox', 'placementX', 'placementY', 'hasPlacement', 'timedAnimation', 'animationPaused', 'pausedFrame', 'singleFrameElapsed', 'singleFrameDuration', 'textEntryActive'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0, 0.0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0.0, 0.0, 0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($remoteInfo, $groupInterface, $gdName, $layerInfo, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->{primitiveDrawing} = $primitiveDrawing;
        $self->{gameLayerList} = $gameLayerList;
        $self->{gameLayerDestroyedList} = $gameLayerDestroyedList;
        $self->{behaviorList} = $behaviorList;
        $self->{gdObject} = $gdObject;
        $self->{animationPaused} = 0;
        $self->{projectWidth} = 0;
        $self->{velocityInterface} = $velocityInterface;
        $self->initPositionXYZ($self->{gdObject}->{xP}, $self->{gdObject}->{yP}, $self->{gdObject}->{zOrder});
        $self->initPosition();
        $self->{worldImage} = $gdObject->{sharedFrame};
        my $factories = (scalar(@{$self->{worldImage}}) == 0 ? $animationInterfaceFactoryInterfaceArray : $org::allbinary::game::layer::GDGameLayer::SHARED_FRAME_FACTORY);
        my $size = scalar(@{$factories});
        my $spriteProjection = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance();
        my $rasterLimit = (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid() ? $org::allbinary::game::layer::GDGameLayer::MAX_ANDROID_SPRITE_EDGE : 2147483647);
        my $targetWidth = $self->{gdObject}->Width(($javax::microedition::lcdui::NullGraphics::NULL_GRAPHICS // java::lang::Object::jstatic('javax::microedition::lcdui::NullGraphics', 'NULL_GRAPHICS')));
        my $targetHeight = $self->{gdObject}->Height(($javax::microedition::lcdui::NullGraphics::NULL_GRAPHICS // java::lang::Object::jstatic('javax::microedition::lcdui::NullGraphics', 'NULL_GRAPHICS')));
        my $longestSide = List::Util::max($targetWidth, $targetHeight);
        if ($longestSide > $rasterLimit && $targetWidth > 0 && $targetHeight > 0) {
            $self->{spriteRasterWidth} = List::Util::max(1, (((((do { use integer; do { use integer; $targetWidth * $rasterLimit } / $longestSide })) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{spriteRasterHeight} = List::Util::max(1, (((((do { use integer; do { use integer; $targetHeight * $rasterLimit } / $longestSide })) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            $self->{spriteRasterWidth} = 0;
            $self->{spriteRasterHeight} = 0;
        }
        for (my $index = 0; $index < $size; $index++) {
            my $animationName = $self->{gdObject}->getAnimationFromIndex($index);
            my $scaleProperties = ($java::lang::Object::jloaded{'org::allbinary::media::ScaleProperties'} // java::lang::Object::jload('org::allbinary::media::ScaleProperties'))->new();
            $scaleProperties->{scaleX} = $self->{gdObject}->{initScaleX} * $self->{gdObject}->{customScale};
            $scaleProperties->{scaleY} = $self->{gdObject}->{initScaleY} * $self->{gdObject}->{customScale};
            $scaleProperties->{scaleWidth} = ($self->{spriteRasterWidth} > 0 ? $self->{spriteRasterWidth} : $targetWidth);
            $scaleProperties->{scaleHeight} = ($self->{spriteRasterHeight} > 0 ? $self->{spriteRasterHeight} : $targetHeight);
            if ($self->{spriteRasterWidth} == 0 && ($animationName // "\x{110000}") ne (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING} // "\x{110000}") && index($animationName, $org::allbinary::game::layer::GDGameLayer::HACK_ANIMATION_NAME) >= 0) {
                $scaleProperties->{shouldScale} = 1;
            }
            if (!(((Scalar::Util::blessed($factories->[$index]) && $factories->[$index]->isa('org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory'))))) {
                $factories->[$index]->setInitialScale($scaleProperties);
            }
        }
        $self->{initIndexedAnimationInterfaceArrayP} = $animationBehavior->init($self->{gdObject}, $factories);
        for my $animation (@{java::lang::Object::jforeach($self->{initIndexedAnimationInterfaceArrayP})}) {
            $spriteProjection->prepareSprite($animation);
        }
        $self->setIndexedAnimationInterfaceArray($self->{initIndexedAnimationInterfaceArrayP});
        if ($self->{initIndexedAnimationInterfaceArrayP}->[0]->getSize() >= 90 && $rotationAdjustment) {
            $self->{resetAnimationBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::ResetRotationAnimationBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::ResetRotationAnimationBehavior'))->getInstance();
        } else {
            $self->{resetAnimationBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::ResetAnimationBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::ResetAnimationBehavior'))->getInstance();
        }
        $animationBehavior->add($self);
        my $dimensionalBehavior = undef;
        if (scalar(@{$self->{initIndexedAnimationInterfaceArrayP}}) > 0 && $self->{initIndexedAnimationInterfaceArrayP}->[0]->isThreed()) {
            $dimensionalBehavior = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDThreedBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::GDThreedBehavior'))->new($animationBehavior, $self->{initIndexedAnimationInterfaceArrayP});
        } else {
            $dimensionalBehavior = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDTwodBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::GDTwodBehavior'))->new($animationBehavior);
        }
        $self->{dimensionalBehavior} = $dimensionalBehavior;
        $self->{combatBaseBehaviorP} = ($java::lang::Object::jloaded{'org::allbinary::game::combat::CombatBaseBehavior'} // java::lang::Object::jload('org::allbinary::game::combat::CombatBaseBehavior'))->new(($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageableBaseBehavior'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageableBaseBehavior'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::GDDestroyableSimpleBehavior'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::GDDestroyableSimpleBehavior'))->new($self));
        $self->{dimensionalBehavior}->reset($self, $gdObject);
        $self->{rectangleArrayOfArrays} = $rectangleArrayOfArrays;
    return $self;
}


sub hasCollisionMask {
    my ($self) = @_;
    return $self->SUPER::hasCollisionMask(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasCollisionMask');
        if (defined($self->{rectangleArrayOfArrays}) && scalar(@{$self->{rectangleArrayOfArrays}}) > 0 && scalar(@{$self->{rectangleArrayOfArrays}->[0]}) > 0) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub setGDObject {
    my ($self, $gdObject) = @_;
    return $self->SUPER::setGDObject(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::setGDObject');
        (++$self->{assignment} > 2147483647 && ($self->{assignment} = -2147483648));
        $self->{gamepadTester} = ($org::allbinary::game::canvas::GDGamepadTester::NONE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGamepadTester', 'NONE'));
        $self->{strokeSurface} = ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY'));
        if (!java::lang::Object::jsame($self->{skeleton}, ($org::allbinary::game::layer::GDSkeletalSprite::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDSkeletalSprite', 'EMPTY')))
            ) {
            $self->{skeleton} = ($org::allbinary::game::layer::GDSkeletalSprite::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDSkeletalSprite', 'EMPTY'));
            $self->{worldImage} = $org::allbinary::game::layer::GDGameLayer::NO_WORLD_IMAGE;
        }
        $self->{spriteMask} = $self;
        $self->{maskSource} = 0;
        my $size = scalar(@{$self->{initIndexedAnimationInterfaceArrayP}});
        for (my $index = 0; $index < $size; $index++) {
            $self->resetFrameTime($self->{initIndexedAnimationInterfaceArrayP}->[$index]);
            $self->{initIndexedAnimationInterfaceArrayP}->[$index]->setFrame($self->{frameUtil}->getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1));
        }
        $gdObject->{angleP} = $self->{gdObject}->{angleP};
        $self->{dimensionalBehavior}->getAnimationBehavior()->setAnimationArray($self->{initIndexedAnimationInterfaceArrayP});
        $self->setIndexedAnimationInterfaceArray($self->{initIndexedAnimationInterfaceArrayP});
        $self->{dimensionalBehavior}->reset($self, $gdObject);
        $self->{gdObject} = $gdObject;
        $self->{animationPaused} = 0;
        $self->{projectWidth} = 0;
        $self->{recolorizer} = ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY'));
        $self->{mirrored} = 0;
        $self->{emitters} = $org::allbinary::game::layer::GDGameLayer::NO_EMITTERS;
        $self->initPositionXYZ($self->{gdObject}->{xP}, $self->{gdObject}->{yP}, $self->{gdObject}->{zOrder});
        $self->initPosition();
        $self->setDestroyed(0);
}


# throws Exception
sub set_jsig_GL {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        my $size = scalar(@{$self->{initIndexedAnimationInterfaceArrayP}});
        my $openGLSurfaceChangedInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $openGLSurfaceChangedInterface = $self->{initIndexedAnimationInterfaceArrayP}->[$index];
            $openGLSurfaceChangedInterface->set($gl);
        }
}

sub set {
return $_[0]->set_jsig_GL(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'javax::microedition::khronos::opengles::GL'));
return $_[0]->SUPER::set(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::layer::CombatProperties'));
return $_[0]->SUPER::set(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::layer::CombatUpdatePlayer'));
    return $_[0]->SUPER::set(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::set');
    return $_[0]->set_jsig_GL(@_[1..$#_]);
}


sub getVelocityProperties {
    my ($self) = @_;
    return $self->SUPER::getVelocityProperties(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getVelocityProperties');
        return $self->{velocityInterface};
}


sub setRotation {
    my ($self, $angleAdjustment) = @_;
    return $self->SUPER::setRotation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRotation');
        $self->{dimensionalBehavior}->getAnimationBehavior()->setRotation($self, $angleAdjustment);
}


sub getInitIndexedAnimationInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getInitIndexedAnimationInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitIndexedAnimationInterfaceArray');
        return $self->{initIndexedAnimationInterfaceArrayP};
}


sub setIndexedAnimationInterfaceArray {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::setIndexedAnimationInterfaceArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setIndexedAnimationInterfaceArray');
        $self->{indexedAnimationInterfaceArrayP} = $animationInterface;
}


sub getIndexedAnimationInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getIndexedAnimationInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getIndexedAnimationInterfaceArray');
        return $self->{indexedAnimationInterfaceArrayP};
}


sub getIndexedAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getIndexedAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getIndexedAnimationInterface');
        return $self->{indexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}];
}


sub getCombatBaseBehavior {
    my ($self) = @_;
    return $self->SUPER::getCombatBaseBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCombatBaseBehavior');
        return $self->{combatBaseBehaviorP};
}


# throws Exception
sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
        $self->{combatBaseBehaviorP}->getDamageableBaseBehavior()->damage($damage, $damageType);
}


# throws Exception
sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        return $self->{combatBaseBehaviorP}->getDamageableBaseBehavior()->getDamage($damageType);
}


# throws Exception
sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        return $self->{combatBaseBehaviorP}->getDestroyableBaseBehavior()->isDestroyed();
}


# throws Exception
sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{gameLayerList}->remove($self);
        $self->{gameLayerDestroyedList}->add($self);
        $self->{combatBaseBehaviorP}->getDestroyableBaseBehavior()->setDestroyed($destroyed);
}


sub move {
    my ($self) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::move');
        my $velocityX = $self->{velocityInterface}->getVelocityXBasicDecimalP()->getUnscaled();
        my $velocityY = $self->{velocityInterface}->getVelocityYBasicDecimalP()->getUnscaled();
        $self->{realX} = do { use integer; $self->{realX} + $velocityX };
        $self->{realY} = do { use integer; $self->{realY} + $velocityY };
        my $scaleFactorValue = $self->{scaleFactorFactory}->{DEFAULT_SCALE_VALUE};
        my $x = (((((do { use integer; $self->{realX} / $scaleFactorValue })) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((((do { use integer; $self->{realY} / $scaleFactorValue })) & 4294967295) ^ 2147483648) - 2147483648);
        $self->SUPER::setPosition($x, $y, $self->{z});
}


sub isMovingX {
    my ($self) = @_;
    return $self->SUPER::isMovingX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMovingX');
        return int(($self->{velocityInterface}->getVelocityXBasicDecimalP()->getScaled() / $self->{SCALE_FACTOR}));
}


sub isMovingY {
    my ($self) = @_;
    return $self->SUPER::isMovingY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMovingY');
        return int(($self->{velocityInterface}->getVelocityYBasicDecimalP()->getScaled() / $self->{SCALE_FACTOR}));
}


sub setPosition {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::setPosition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setPosition');
        $self->SUPER::setPosition($x, $y, $z);
        my $scaleFactorValue = ($java::lang::Object::jloaded{'org::allbinary::logic::math::ScaleFactorFactory'} // java::lang::Object::jload('org::allbinary::logic::math::ScaleFactorFactory'))->getInstance()->{DEFAULT_SCALE_VALUE};
        $self->{realX} = (((($x * $scaleFactorValue) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{realY} = (((($y * $scaleFactorValue) & 4294967295) ^ 2147483648) - 2147483648);
}


sub AddForceUsingPolarCoordinates_j3_1 {
    my ($self, $angle, $length, $clearing) = @_;
        $self->AddForceUsingPolarCoordinates_jsig_FLOAT_FLOAT_FLOAT($angle, $length, $clearing);
}
BEGIN { *AddForceUsingPolarCoordinates_jsig_DOUBLE_DOUBLE_DOUBLE = \&AddForceUsingPolarCoordinates_j3_1; }


sub AddForceUsingPolarCoordinates_j3_2 {
    my ($self, $angle, $length, $clearing) = @_;
        my $adjustedAngle = ((int(java::lang::Object::jd2i($angle)) + 32768) % 65536 - 32768);
        while ($adjustedAngle > 359) {
            $adjustedAngle = ((int($adjustedAngle - 360) + 32768) % 65536 - 32768);
        }
        while ($adjustedAngle < 0) {
            $adjustedAngle = ((int($adjustedAngle + 360) + 32768) % 65536 - 32768);
        }
        $self->{gdObject}->{forceAngle} = $adjustedAngle;
        $self->{velocityInterface}->setVelocityi(do { use integer; java::lang::Object::jd2l($length) * $self->{SCALE_FACTOR2} }, $adjustedAngle, 0);
        if ($clearing == 1.0) {
            if (java::lang::Object::jsame($self->{processor}, $self->{moveProcessor})
            ) {
                $self->{processor} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::MoveAndUpdateProcessor'->new($self) };
            }
        }
}
BEGIN { *AddForceUsingPolarCoordinates_jsig_FLOAT_FLOAT_FLOAT = \&AddForceUsingPolarCoordinates_j3_2; }

sub AddForceUsingPolarCoordinates {
    my ($invocant, @arguments) = @_;
    return AddForceUsingPolarCoordinates_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::AddForceUsingPolarCoordinates(@arguments) if __PACKAGE__->can('SUPER::AddForceUsingPolarCoordinates');
    die "No method AddForceUsingPolarCoordinates takes " . scalar(@arguments) . " arguments";
}

sub AddForceUsingPolarCoordinates_j3 {
    my ($invocant, @arguments) = @_;
    return AddForceUsingPolarCoordinates_j3_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]) && !ref($arguments[2]);
    return AddForceUsingPolarCoordinates_j3_2($invocant, @arguments);
}


sub linearVelocityAngle {
    my ($self) = @_;
    return $self->SUPER::linearVelocityAngle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::linearVelocityAngle');
        my $vx = $self->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled();
        my $vy = $self->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled();
        return int(java::lang::Object::jround_long(((atan2($vy, $vx)) * 180 / 3.14159265358979)));
}


sub StopForce {
    my ($self) = @_;
    return $self->SUPER::StopForce(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::StopForce');
        $self->{velocityInterface}->setVelocityi(0, 0, 0);
}


sub AddForce_j2_1 {
    my ($self, $x, $y) = @_;
        $self->AddForce_jsig_INT_INT(int(java::lang::Object::jround_long($x)), int(java::lang::Object::jround_long($y)));
}
BEGIN { *AddForce_jsig_DOUBLE_DOUBLE = \&AddForce_j2_1; }


sub AddForce_j2_2 {
    my ($self, $x, $y) = @_;
        $self->{velocityInterface}->getVelocityXBasicDecimalP()->setint((((($x * $self->{SCALE_FACTOR2}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{velocityInterface}->getVelocityYBasicDecimalP()->setint((((($y * $self->{SCALE_FACTOR2}) & 4294967295) ^ 2147483648) - 2147483648));
}
BEGIN { *AddForce_jsig_INT_INT = \&AddForce_j2_2; }

sub AddForce {
    my ($invocant, @arguments) = @_;
    return AddForce_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::AddForce(@arguments) if __PACKAGE__->can('SUPER::AddForce');
    die "No method AddForce takes " . scalar(@arguments) . " arguments";
}

sub AddForce_j2 {
    my ($invocant, @arguments) = @_;
    return AddForce_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return AddForce_j2_2($invocant, @arguments);
}


sub rememberPlacement {
    my ($self) = @_;
    return $self->SUPER::rememberPlacement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::rememberPlacement');
        $self->{placementX} = $self->{gdObject}->{xP};
        $self->{placementY} = $self->{gdObject}->{yP};
        $self->{hasPlacement} = 1;
}


sub restorePlacement {
    my ($self) = @_;
    return $self->SUPER::restorePlacement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::restorePlacement');
        if (!java::lang::Object::jsame($self->{titleMenu}, ($org::allbinary::game::canvas::GDTitleMenu::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDTitleMenu', 'EMPTY')))
            ) {
            $self->{titleMenu}->reset($self);
        }
        if (!java::lang::Object::jsame($self->{upgradePicker}, ($org::allbinary::game::canvas::GDUpgradePicker::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDUpgradePicker', 'EMPTY')))
            ) {
            $self->{upgradePicker}->reset();
        }
        if (!java::lang::Object::jsame($self->{characterSelector}, ($org::allbinary::game::canvas::GDCharacterSelector::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDCharacterSelector', 'EMPTY')))
            ) {
            $self->{characterSelector}->reset();
        }
        if (!java::lang::Object::jsame($self->{gameOverDialog}, ($org::allbinary::game::canvas::GDGameOverDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameOverDialog', 'EMPTY')))
            ) {
            $self->{gameOverDialog}->reset();
        }
        if (!java::lang::Object::jsame($self->{dialogueBox}, ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY')))
            ) {
            $self->{dialogueBox}->reset();
        }
        $self->{transition} = ($org::allbinary::game::canvas::GDFlashTransition::NONE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDFlashTransition', 'NONE'));
        $self->{textEntryActive} = 0;
        $self->{textEntryValue} = "";
        if (!java::lang::Object::jsame($self->{dialog}, ($org::allbinary::game::canvas::GDSettingsDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'EMPTY')))
            ) {
            $self->{dialog}->reset($self);
        }
        if (!java::lang::Object::jsame($self->{shop}, ($org::allbinary::game::canvas::GDShopDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDShopDialog', 'EMPTY')))
            ) {
            $self->{shop}->reset($self);
        }
        $self->{floatingLabel} = "";
        if ($self->{hasPlacement}) {
            $self->{gdObject}->setX_jsig_INT($self->{placementX});
            $self->{gdObject}->setY_jsig_INT($self->{placementY});
            $self->updatePosition();
        }
}


sub updatePosition {
    my ($self) = @_;
    return $self->SUPER::updatePosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updatePosition');
        $self->setPosition($self->{gdObject}->{xP}, $self->{gdObject}->{yP}, $self->{gdObject}->{zOrder});
}


sub updateSize {
    my ($self) = @_;
    return $self->SUPER::updateSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSize');
        $self->setWidth($self->{gdObject}->{width});
        $self->setHeight($self->{gdObject}->{height});
}


# throws Exception
sub process {
    my ($self, $timeDelta) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        $self->{processor}->processt($timeDelta);
}


sub updateGDObject {
    my ($self, $timeDelta) = @_;
    return $self->SUPER::updateGDObject(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateGDObject');
        $self->{gdObject}->setX_jsig_INT($self->{x});
        $self->{gdObject}->setY_jsig_INT($self->{y});
        $self->updateRotation($timeDelta);
        my $opacity = java::lang::Object::jd2i($self->{gdObject}->{opacity});
        if ($opacity < 0) {
            $opacity = 0;
        }
        my $size = scalar(@{$self->{initIndexedAnimationInterfaceArrayP}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{initIndexedAnimationInterfaceArrayP}->[$index]->setAlpha($opacity);
            $self->{scalableProcessor}->process($self, $self->{initIndexedAnimationInterfaceArrayP}->[$index]);
            if (!java::lang::Object::jsame(do { my $jc = $self->{gdObject}->{basicColor}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR})
            ) {
                $self->{initIndexedAnimationInterfaceArrayP}->[$index]->changeBasicColor($self->{gdObject}->{basicColor});
            }
        }
}


# throws Exception
sub hasAnimationEnded {
    my ($self) = @_;
    return $self->SUPER::hasAnimationEnded(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasAnimationEnded');
        my $current = $self->{initIndexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}];
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDIndividualAnimationBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::GDIndividualAnimationBehavior'))->hasAnimationEnded($current);
}


sub resetFrameTime {
    my ($self, $animation) = @_;
    return $self->SUPER::resetFrameTime(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::IndexedAnimation'))) && __PACKAGE__->can('SUPER::resetFrameTime');
        if ((Scalar::Util::blessed($animation->getAnimationBehavior()) && $animation->getAnimationBehavior()->isa('org::allbinary::animation::IndexedAnimationBehavior'))) {
            my $behavior = $animation->getAnimationBehavior();
            $behavior->{elapsedTime} = 0;
        }
}


sub pauseAnimation {
    my ($self) = @_;
    return $self->SUPER::pauseAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pauseAnimation');
        $self->{pausedFrame} = $self->getIndexedAnimationInterface()->getFrame();
        $self->{animationPaused} = 1;
}


sub changeFrame {
    my ($self, $frame) = @_;
    return $self->SUPER::changeFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::changeFrame');
        $self->getIndexedAnimationInterface()->setFrame($frame);
        $self->{pausedFrame} = $frame;
}


sub advanceSingleFrame {
    my ($self, $delta, $duration) = @_;
    return $self->SUPER::advanceSingleFrame(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::advanceSingleFrame');
        if ($self->{timedAnimation} != $self->{gdObject}->{animation}) {
            $self->{timedAnimation} = $self->{gdObject}->{animation};
            $self->{singleFrameElapsed} = 0;
        }
        $self->{singleFrameDuration} = $duration;
        if (!($self->{animationPaused}) && $duration >= 0 && $self->{singleFrameElapsed} < $duration) {
            $self->{singleFrameElapsed} = do { use integer; $self->{singleFrameElapsed} + (java::lang::Object::jround_long($delta * abs($self->{gdObject}->{timeScale}))) };
        }
}


# throws Exception
sub singleFrameEnded {
    my ($self) = @_;
    return $self->SUPER::singleFrameEnded(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::singleFrameEnded');
        if ($self->{timedAnimation} != $self->{gdObject}->{animation}) {
            return 0;
        }
        return $self->{singleFrameDuration} >= 0 && $self->{singleFrameElapsed} >= $self->{singleFrameDuration};
}


sub resetAnimation {
    my ($self) = @_;
    return $self->SUPER::resetAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::resetAnimation');
        $self->{pausedFrame} = 0;
        $self->{timedAnimation} = -1;
        $self->resetFrameTime($self->{initIndexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}]);
        $self->{resetAnimationBehavior}->resetAnimation($self->{indexedAnimationInterfaceArrayP}, $self->{gdObject}->{animation});
}


# throws Exception
sub animate {
    my ($self, $timeDelta) = @_;
    return $self->SUPER::animate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::animate');
        $self->{velocityBehavior}->reduce($self->{velocityInterface}, 30, 100);
        if (!java::lang::Object::jsame($self->{gdObject}->{video}, ($org::allbinary::game::layout::GDVideoTimeline::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layout::GDVideoTimeline', 'EMPTY')))
            ) {
            my $clip = $self->{gdObject}->{video};
            $clip->advance($timeDelta);
            do { my $jo = $self->{gdObject}; $jo->{animation} = $clip->strip() };
            $self->changeFrame($clip->offset());
        } elsif ($self->{animationPaused}) {
            my $current = $self->getIndexedAnimationInterface();
            if ($current->getFrame() != $self->{pausedFrame} && $self->{pausedFrame} >= 0 && (0 + $self->{pausedFrame}) < $current->getSize()) {
                $current->setFrame($self->{pausedFrame});
            }
        } else {
            $self->{dimensionalBehavior}->getAnimationBehavior()->animate($self->{gdObject}, $self->{initIndexedAnimationInterfaceArrayP}, $timeDelta);
        }
        $self->{primitiveDrawing}->nextFrame();
}


sub updateRotation {
    my ($self, $timeDelta) = @_;
    return $self->SUPER::updateRotation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateRotation');
        $self->{dimensionalBehavior}->updateRotation($self, $timeDelta);
}


sub setScaleWidth {
    my ($self, $value) = @_;
    return $self->SUPER::setScaleWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setScaleWidth');
        $self->{gdObject}->{scaleX} = $value;
        $self->{projectWidth} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance()->supportsWidthScale() && java::lang::Object::jsame(do { my $jc = $self->{scalableProcessor}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::ScalableBaseProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::ScalableBaseProcessor'))->getInstance())
            ;
        if (!($self->{projectWidth})) {
            $self->setScalable();
            $self->updateGDObject(0);
        }
        $self->updateSize();
}


sub setScalable {
    my ($self) = @_;
    return $self->SUPER::setScalable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setScalable');
        $self->{projectWidth} = 0;
        if (java::lang::Object::jsame(do { my $jc = $self->{scalableProcessor}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::ScalableBaseProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::ScalableBaseProcessor'))->getInstance())
            ) {
            my $size = scalar(@{$self->{initIndexedAnimationInterfaceArrayP}});
            for (my $index = 0; $index < $size; $index++) {
                $self->{initIndexedAnimationInterfaceArrayP}->[$index]->setMaxScale(5.0, 5.0);
            }
        }
        $self->{scalableProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::ScalableProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::ScalableProcessor'))->getInstance();
}


# throws Exception
sub isDestination {
    my ($self, $gdGameLayer) = @_;
    return $self->SUPER::isDestination(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isDestination');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub AnimationFrameCount {
    my ($self) = @_;
    return $self->SUPER::AnimationFrameCount(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::AnimationFrameCount');
        return $self->getIndexedAnimationInterface()->getSize();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->paintView($graphics, $self->{viewOriginX}, $self->{viewOriginY}, 0);
}


sub paintView {
    my ($self, $graphics, $originX, $originY, $captured) = @_;
    return $self->SUPER::paintView(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintView');
        if ($self->{maskSource}) {
            return;
        }
        my $source = $self->{spriteMask};
        if (java::lang::Object::jsame($source, $self)
             || !($source->{maskSource}) || $source->{assignment} != $self->{maskAssignment}) {
            $self->paintContents($graphics, $originX, $originY, $captured);
            return;
        }
        my $mask = $source->{gdObject};
        my $width = java::lang::Object::jround_int($mask->{width} * abs($mask->{scaleX}));
        my $height = java::lang::Object::jround_int($mask->{height} * abs($mask->{scaleY}));
        if ($width <= 0 || $height <= 0) {
            return;
        }
        my $x = (((($source->getXP() - (($captured ? $originX : $source->{viewOriginX})) - int(java::lang::Object::jround_long($width * $mask->{maskAnchorX}))) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($source->getYP() - (($captured ? $originY : $source->{viewOriginY})) - int(java::lang::Object::jround_long($height * $mask->{maskAnchorY}))) & 4294967295) ^ 2147483648) - 2147483648);
        my $clipX = $graphics->getClipX();
        my $clipY = $graphics->getClipY();
        my $clipWidth = $graphics->getClipWidth();
        my $clipHeight = $graphics->getClipHeight();
        my $projection = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance();
        my $saved = $projection->clipViewport($graphics, $x, $y, $width, $height);
        try {
            $self->paintContents($graphics, $originX, $originY, $captured);
        } catch ($exception) { die $exception; } finally {
            $projection->restoreViewport($graphics, $saved, $clipX, $clipY, $clipWidth, $clipHeight);
        }
}


sub paintContents {
    my ($self, $graphics, $originX, $originY, $captured) = @_;
    return $self->SUPER::paintContents(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintContents');
        if (!($self->{sceneLayerVisible})) {
            return;
        }
        if (scalar(@{$self->{transition}}) != 0) {
            $self->{transition}->[0]->paint($graphics);
            return;
        }
        if (!java::lang::Object::jsame($self->{lightMap}, ($org::allbinary::game::layer::GDLightMap::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLightMap', 'NONE')))
            ) {
            $self->{lightMap}->paint($graphics);
            return;
        }
        if (!java::lang::Object::jsame($self->{chatBubble}, ($org::allbinary::game::layer::GDChatBubble::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDChatBubble', 'NONE')))
            ) {
            $self->{chatBubble}->paint($graphics, $self);
            return;
        }
        try {
            $self->SUPER::paintFirst($graphics);
            my $viewPosition = $self->getViewPosition();
            my $x = (((($viewPosition->getX() - $originX) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($viewPosition->getY() - $originY) & 4294967295) ^ 2147483648) - 2147483648);
            if (!java::lang::Object::jsame($self->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
            ) {
                $self->{strokeSurface}->paint($graphics, $x, $y);
                return;
            }
            if (!($captured) && !java::lang::Object::jsame($self->{renderView}, ($org::allbinary::game::layer::GDRenderView::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDRenderView', 'EMPTY')))
             && $self->{renderView}->paint($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height})) {
                return;
            }
            my $zoom = ($captured ? 1.0 : $self->{viewZoom});
            my $projection = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance();
            my $widthScale = ($self->{projectWidth} ? abs($self->{gdObject}->{scaleX}) : 1.0);
            if ($widthScale == 0.0) {
                return;
            }
            my $spriteGraphics = ($widthScale == 1.0 ? $graphics : $projection->scaleWidth($graphics, $widthScale, $x));
            if ($self->{mirrored}) {
                $projection->reflect($graphics, $zoom, $y, $self->{gdObject}->{height});
            } elsif ($zoom != 1.0) {
                $projection->transform($graphics, $zoom);
            }
            if ($self->{sliderAngle} != 0) {
                $projection->rotateSlider($graphics, $zoom, $self->{sliderAngle}, (((($x + int(((((($self->getX2() - $self->getXP()) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int(((((($self->getY2() - $self->getYP()) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648));
            }
            my $palette = $self->{recolorizer};
            my $fade = $self->{gdObject}->{opacity} < 255.0 && ((java::lang::Object::jsame($palette, ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY')))
             ? scalar(@{$self->{worldImage}}) == 0 : $self->{tiledImage} || scalar(@{$self->{panelMargins}}) > 0));
            my $previousAlpha = ($fade ? $projection->beginOpacity($graphics, java::lang::Object::jfmax(0, do { my $jl = $self->{gdObject}->{opacity}; my $jr = 255; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) : 1);
            try {
                if (!java::lang::Object::jsame($self->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
                    $self->{field}->paintFill($graphics);
                }
                if (!java::lang::Object::jsame($self->{fieldMask}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
             && scalar(@{$self->{worldImage}}) > 0) {
                    $self->{fieldMask}->paint($spriteGraphics, $self->{worldImage}->[0], $x, $y);
                    return;
                }
                if (scalar(@{$self->{emitters}}) != 0) {
                    $self->{emitters}->[0]->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{pathOverlay}, ($org::allbinary::game::canvas::GDPathMotion::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDPathMotion', 'EMPTY')))
            ) {
                    $self->{pathOverlay}->paint($self, $graphics, $x, $y);
                }
                if (!java::lang::Object::jsame($self->{viewControl}, ($org::allbinary::game::layer::GDViewControl::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDViewControl', 'EMPTY')))
            ) {
                    $self->{viewControl}->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{dialogueBox}, ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY')))
            ) {
                    $self->{dialogueBox}->paint($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height});
                    return;
                }
                if (!java::lang::Object::jsame($self->{gameOverDialog}, ($org::allbinary::game::canvas::GDGameOverDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameOverDialog', 'EMPTY')))
            ) {
                    $self->{gameOverDialog}->paint($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height});
                    return;
                }
                if (!java::lang::Object::jsame($self->{questPanel}, do { my $jowner = 'org::allbinary::game::canvas::GDQuestUI'; java::lang::Object::jload($jowner); $jowner =~ s/[^:]+\z/Panel/; java::lang::Object::jstatic($jowner, 'EMPTY') })
            ) {
                    $self->{questPanel}->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{characterSelector}, ($org::allbinary::game::canvas::GDCharacterSelector::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDCharacterSelector', 'EMPTY')))
            ) {
                    $self->{characterSelector}->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{weaponHud}, ($org::allbinary::game::canvas::GDWeaponHud::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDWeaponHud', 'EMPTY')))
            ) {
                    $self->{weaponHud}->paint($graphics, $x, $y, int(Time::HiRes::time() * 1000));
                    return;
                }
                if (scalar(@{$self->{gamepadTester}}) > 0) {
                    $self->{gamepadTester}->[0]->paint($graphics, $self, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{upgradePicker}, ($org::allbinary::game::canvas::GDUpgradePicker::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDUpgradePicker', 'EMPTY')))
            ) {
                    $self->{upgradePicker}->paint($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height});
                    return;
                }
                if (!java::lang::Object::jsame($self->{abilities}, ($org::allbinary::game::layer::GDAbilityBar::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDAbilityBar', 'EMPTY')))
            ) {
                    $self->{abilities}->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{buttonEffect}, ($org::allbinary::game::layer::GDButtonEffect::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDButtonEffect', 'EMPTY')))
             && $self->{buttonEffect}->paint($graphics, $x, $y)) {
                    return;
                }
                if (!java::lang::Object::jsame($self->{scrollView}, ($org::allbinary::game::layer::GDScrollView::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDScrollView', 'EMPTY')))
            ) {
                    $self->{scrollView}->paint($graphics, $x, $y);
                    return;
                }
                if (!java::lang::Object::jsame($self->{styledText}, ($org::allbinary::game::layer::GDRichText::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDRichText', 'NONE')))
             && $self->{styledText}->paint($graphics, $self, $x, $y)) {
                    $self->{primitiveDrawing}->paintXY($graphics, $x, $y);
                } elsif (scalar(@{$self->{worldImage}}) > 0 || !java::lang::Object::jsame($palette, ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY')))
            ) {
                    my $image = (java::lang::Object::jsame($palette, ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY')))
             ? $self->{worldImage}->[0] : $palette->frame($self->{gdObject}->{animation}, $self->getIndexedAnimationInterface()->getFrame()));
                    if ($self->{pathFrame}) {
                        my $sx = abs($self->{gdObject}->{scaleX});
                        my $sy = abs($self->{gdObject}->{scaleY});
                        $image->draw($graphics, (((($x - int(java::lang::Object::jround_long($self->{pathOriginX} * $sx))) & 4294967295) ^ 2147483648) - 2147483648), (((($y - int(java::lang::Object::jround_long($self->{pathOriginY} * $sy))) & 4294967295) ^ 2147483648) - 2147483648), $self->{gdObject}->Angle(), java::lang::Object::jround_int($self->{gdObject}->{width} * $sx), java::lang::Object::jround_int($self->{gdObject}->{height} * $sy));
                    } elsif (scalar(@{$self->{panelMargins}}) > 0) {
                        $image->panel($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height}, $self->{panelMargins}, $self->{panelTiled});
                    } elsif ($self->{tiledImage}) {
                        $image->tile($graphics, $x, $y, $self->{gdObject}->{width}, $self->{gdObject}->{height}, java::lang::Object::jd2i(POSIX::floor($self->{textureOffsetX})), java::lang::Object::jd2i(POSIX::floor($self->{textureOffsetY})), java::lang::Object::jd2i($self->{gdObject}->{opacity}));
                    } else {
                        my $rgb = (java::lang::Object::jsame(do { my $jc = $self->{gdObject}->{basicColor}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR})
             ? 0xffffff : ((((int($self->{gdObject}->{basicColor} // java::lang::Object::jnpe()) & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648));
                        my $opacity = List::Util::max(0, List::Util::min(255, java::lang::Object::jd2i($self->{gdObject}->{opacity})));
                        if (java::lang::Object::jsame($self->{worldImage}, $self->{gdObject}->{sharedFrame})
             && scalar(@{$self->{worldImage}}) > 0 && java::lang::Object::jsame($palette, ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY')))
             && $rgb == 0xffffff && $opacity == 255 && $self->{gdObject}->Angle() == 0 && (0 + $self->{gdObject}->{width}) == $image->getSource()->getWidth() && (0 + $self->{gdObject}->{height}) == $image->getSource()->getHeight()) {
                            $graphics->drawImage($image->getSource(), $x, $y, ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
                        } else {
                            $image->draw($graphics, (((($x - $self->{skeleton}->offsetX($self->{gdObject}->{width})) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $self->{skeleton}->offsetY($self->{gdObject}->{height})) & 4294967295) ^ 2147483648) - 2147483648), $self->{gdObject}->Angle(), $self->{gdObject}->{width}, $self->{gdObject}->{height}, (((((((($opacity << 24) & 4294967295) ^ 2147483648) - 2147483648) | $rgb) & 4294967295) ^ 2147483648) - 2147483648));
                        }
                    }
                } elsif (java::lang::Object::jsame($self->{bitmapText}, ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY')))
            ) {
                    if ($self->{centeredTextBox}) {
                        my $text = $self->{initIndexedAnimationInterfaceArrayP}->[0];
                        my $textX = (((($x + int(((((((0 + $self->{gdObject}->{width}) - $text->getWidth()) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                        my $textY = (((($y - int($text->getFontHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                        $self->{indexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}]->paintXY($spriteGraphics, $textX, $textY);
                    } elsif ($self->{spriteRasterWidth} > 0) {
                        my $width = $self->{gdObject}->{width};
                        my $height = $self->{gdObject}->{height};
                        my $left = $spriteGraphics->getClipX();
                        my $top = $spriteGraphics->getClipY();
                        my $clipWidth = $spriteGraphics->getClipWidth();
                        my $clipHeight = $spriteGraphics->getClipHeight();
                        my $saved = $projection->clipViewport($spriteGraphics, $x, $y, $width, $height);
                        try {
                            my $transformed = $projection->viewport($spriteGraphics, $x, $y, do { my $jl = $width; my $jr = $self->{spriteRasterWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $height; my $jr = $self->{spriteRasterHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                            $self->{indexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}]->paintXY($spriteGraphics, ($transformed ? 0 : $x), ($transformed ? 0 : $y));
                        } catch ($exception) { die $exception; } finally {
                            $projection->restoreViewport($spriteGraphics, $saved, $left, $top, $clipWidth, $clipHeight);
                        }
                    } else {
                        $self->{indexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}]->paintXY($spriteGraphics, $x, $y);
                    }
                    $self->{primitiveDrawing}->paintXY($graphics, $x, $y);
                } elsif ($self->{gdObject}->{opacity} > 0.0) {
                    $self->{bitmapText}->paint($graphics, $x, $y);
                }
            } catch ($exception) { die $exception; } finally {
                if ($fade) {
                    $projection->endOpacity($graphics, $previousAlpha);
                }
                if ($self->{sliderAngle} != 0 || $self->{mirrored} || $zoom != 1.0) {
                    $projection->transform($graphics, 1.0);
                }
            }
            if (!java::lang::Object::jsame($self->{titleMenu}, ($org::allbinary::game::canvas::GDTitleMenu::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDTitleMenu', 'EMPTY')))
            ) {
                $self->{titleMenu}->paint($graphics, $x, $y);
            }
            if (!java::lang::Object::jsame($self->{dialog}, ($org::allbinary::game::canvas::GDSettingsDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'EMPTY')))
            ) {
                $self->{dialog}->paint($graphics, $x, $y);
            }
            if (!java::lang::Object::jsame($self->{shop}, ($org::allbinary::game::canvas::GDShopDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDShopDialog', 'EMPTY')))
            ) {
                $self->{shop}->paint($graphics, $x, $y);
            }
            if (!((length($self->{floatingLabel}) == 0))) {
                'org::allbinary::game::canvas::GDShopDialog'->paintNotice($graphics, $x, $y, $self->{floatingLabel});
            }
            if (!java::lang::Object::jsame($self->{selector}, ($org::allbinary::game::layer::GDLevelSelector::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDLevelSelector', 'NONE')))
            ) {
                $self->{selector}->paint($graphics, $x, $y);
            }
            if (!java::lang::Object::jsame($self->{minimap}, ($org::allbinary::game::layer::GDMinimap::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDMinimap', 'NONE')))
            ) {
                $self->{minimap}->paint($graphics, $x, $y);
            }
            if (!($captured) && !(($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) && java::lang::Object::jsame($self->{bitmapText}, ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY')))
             && scalar(@{$self->{worldImage}}) == 0) {
                $self->paintDebug($graphics);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "paint", $e);
            } else { die $jexception; }}
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        if (!($self->{sceneLayerVisible})) {
            return;
        }
        try {
            my $viewPosition = $self->getViewPosition();
            my $x = (((($viewPosition->getX() - $self->{viewOriginX}) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($viewPosition->getY() - $self->{viewOriginY}) & 4294967295) ^ 2147483648) - 2147483648);
            my $z = $viewPosition->getZ();
            $self->{indexedAnimationInterfaceArrayP}->[$self->{gdObject}->{animation}]->paintThreedXYZ($graphics, $x, $y, $z);
            $self->{primitiveDrawing}->paintThreedXYZ($graphics, $x, $y, $z);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "paintThreed", $e);
            } else { die $jexception; }}
}


sub paintPoints {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintPoints');
}


sub paintAngle {
    my ($self, $angle, $graphics) = @_;
    return $self->SUPER::paintAngle(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::paintAngle');
        my $adjustedAngle = $angle;
}


sub paintDebug {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintDebug(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintDebug');
        if (!($self->{sceneLayerVisible})) {
            return;
        }
        $self->SUPER::paintDebug($graphics);
        $self->getCollidableInferface()->paint($self, $graphics);
}


sub setBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColor');
        $self->{initIndexedAnimationInterfaceArrayP}->[0]->setBasicColorP($basicColor);
}


sub setBackgroundBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBackgroundBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBackgroundBasicColor');
        $self->{initIndexedAnimationInterfaceArrayP}->[0]->setBackgroundBasicColorP($basicColor);
}


sub setText_j1_1 {
    my ($self, $value) = @_;
        $self->setText_jsig_String(("" . ($value)));
}
BEGIN { *setText_jsig_INT = \&setText_j1_1; }


sub setText_j1_2 {
    my ($self, $text) = @_;
        my $textInterface = ($self->{initIndexedAnimationInterfaceArrayP}->[0]);
        if (!defined($text)) {
            $textInterface->setTextWithOnMeasure($self->{stringUtil}->{EMPTY_STRING}, $self->{textChangeListener});
        } else {
            $textInterface->setTextWithOnMeasure($text, $self->{textChangeListener});
        }
}
BEGIN { *setText_jsig_String = \&setText_j1_2; }

sub setText {
    my ($invocant, @arguments) = @_;
    return setText_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::setText(@arguments) if __PACKAGE__->can('SUPER::setText');
    die "No method setText takes " . scalar(@arguments) . " arguments";
}

sub setText_j1 {
    my ($invocant, @arguments) = @_;
    return setText_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return setText_j1_2($invocant, @arguments);
}


sub onMeasure {
    my ($self) = @_;
    return $self->SUPER::onMeasure(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onMeasure');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub Text {
    my ($self) = @_;
    return $self->SUPER::Text(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::Text');
        if ($self->{textEntryActive}) {
            return $self->{textEntryValue};
        }
        my $textInterface = ($self->{initIndexedAnimationInterfaceArrayP}->[0]);
        return $textInterface->getText();
}


sub getDimensionalBehavior {
    my ($self) = @_;
    return $self->SUPER::getDimensionalBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDimensionalBehavior');
        return $self->{dimensionalBehavior};
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub Value {
    my ($self) = @_;
    return $self->SUPER::Value(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::Value');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
    return $self->SUPER::toStringAppend(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toStringAppend');
        $self->SUPER::toStringAppend($stringBuffer);
        if (defined($self->{dimensionalBehavior})) {
            $self->{dimensionalBehavior}->getAnimationBehavior()->toString($self->{gdObject}, $stringBuffer);
        }
        $stringBuffer->append(java::lang::Object::jstring($self->{gdObject}));
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->toStringAppend($stringBuffer);
        return java::lang::Object::jstring($stringBuffer);
}
{
    package org::allbinary::game::layer::MoveProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{gameLayer} = undef unless exists $self->{gameLayer};
    }
    

    sub new {
        my ($class, $gameLayer) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{gameLayer} = $gameLayer;
        return $self;
    }
    

    # throws Exception
    sub processt {
        my ($self, $timeDelta) = @_;
        return $self->SUPER::processt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processt');
            $self->{gameLayer}->move();
    }
    }

{
    package org::allbinary::game::layer::MoveAndUpdateProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{gameLayer} = undef unless exists $self->{gameLayer};
    }
    

    sub new {
        my ($class, $gameLayer) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{gameLayer} = $gameLayer;
        return $self;
    }
    

    # throws Exception
    sub processt {
        my ($self, $timeDelta) = @_;
        return $self->SUPER::processt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processt');
            $self->{gameLayer}->move();
            $self->{gameLayer}->updateGDObject($timeDelta);
    }
    }

{
    package org::allbinary::game::layer::GDTextChangeListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::animation::text::TextChangeListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{gameLayer} = undef unless exists $self->{gameLayer};
    }
    

    sub new {
        my ($class, $gameLayer) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{gameLayer} = $gameLayer;
        return $self;
    }
    

    sub onMeasure {
        my ($self) = @_;
        return $self->SUPER::onMeasure(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onMeasure');
            if (!($self->{gameLayer}->{centeredTextBox})) {
                $self->{gameLayer}->onMeasure();
            }
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
use org::allbinary::game::canvas::GDPathMotion ();
use org::allbinary::game::canvas::GDTitleMenu ();
use org::allbinary::game::canvas::GDUpgradePicker ();
use org::allbinary::game::canvas::GDGamepadTester ();
use org::allbinary::game::canvas::GDWeaponHud ();
use org::allbinary::game::canvas::GDCharacterSelector ();
use org::allbinary::game::canvas::GDQuestUI ();
use org::allbinary::game::canvas::GDGameOverDialog ();
use org::allbinary::game::canvas::GDDialogueBox ();
use org::allbinary::game::canvas::GDFlashTransition ();
use org::allbinary::game::canvas::GDRecolorizer ();
use org::allbinary::game::canvas::GDSettingsDialog ();
use org::allbinary::game::canvas::GDShopDialog ();
use javax::microedition::lcdui::NullGraphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::IndexedAnimationBehavior ();
use org::allbinary::animation::NullIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory ();
use org::allbinary::animation::text::TextChangeListener ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::game::combat::CombatBaseBehavior ();
# lazy: use org::allbinary::game::combat::damage::DamageableBaseBehavior ();
# lazy: use org::allbinary::game::combat::destroy::GDDestroyableSimpleBehavior ();
# lazy: use org::allbinary::game::layout::GDObject ();
use org::allbinary::game::layout::GDVideoTimeline ();
# lazy: use org::allbinary::game::identification::Group ();
use org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
use org::allbinary::game::physics::velocity::DragVelocityBehavior ();
# lazy: use org::allbinary::game::physics::velocity::VelocityBehaviorBase ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::math::ScaleFactorFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::FrameUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::animation::text::TextInterface ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::game::layer::GDBitmapText ();
use org::allbinary::game::layer::GDRectanglePath ();
use org::allbinary::game::layer::GDStrokeSurface ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
use org::allbinary::game::layer::GDAbilityBar ();
use org::allbinary::game::layer::GDViewControl ();
use org::allbinary::game::layer::GDMarchingField ();
use org::allbinary::game::layer::GDScrollView ();
use org::allbinary::game::layer::GDButtonEffect ();
use org::allbinary::game::layer::GDRichText ();
use org::allbinary::game::layer::GDSkeletalSprite ();
use org::allbinary::game::layer::GDTiledScene ();
use org::allbinary::game::layer::GDMutableGrid ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
# lazy: use org::allbinary::game::layer::GDCameraProjection ();
use org::allbinary::game::layer::GDRenderView ();
use org::allbinary::game::layer::GDLightMap ();
use org::allbinary::game::layer::GDLevelSelector ();
use org::allbinary::game::layer::GDMinimap ();
use org::allbinary::game::layer::GDChatBubble ();
# lazy: use org::allbinary::game::layer::ScalableBaseProcessor ();
# lazy: use org::allbinary::game::layer::ResetAnimationBehavior ();
# lazy: use org::allbinary::game::layer::ResetRotationAnimationBehavior ();
# lazy: use org::allbinary::game::layer::GDTwodBehavior ();
# lazy: use org::allbinary::game::layer::GDThreedBehavior ();
# lazy: use org::allbinary::game::layer::GDIndividualAnimationBehavior ();
# lazy: use org::allbinary::game::layer::ScalableProcessor ();
use java::lang::System ();

1;

