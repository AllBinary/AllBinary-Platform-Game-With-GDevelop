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

#Similar to ScollBar
package org::allbinary::animation::compound::SliderAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterfaceArray} = undef unless exists $self->{animationInterfaceArray};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{value} = 0 unless exists $self->{value};
    $self->{hasFocus} = 0 unless exists $self->{hasFocus};
}


sub new {
    my ($class, $animationInterfaceArray, $width, $height, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'width', 'height', 'dx', 'value', 'hasFocus'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{animationInterfaceArray} = $animationInterfaceArray;
        $self->{dx} = $self->{animationInterfaceArray}->[3]->getDx();
        $self->{width} = $width;
        $self->{height} = $height;
        my $animation = $self->{animationInterfaceArray}->[4];
        if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
            my $h = $self->dxhack();
            $animation->setDy(((((int(((((-($h)) & 4294967295) ^ 2147483648) - 2147483648) / 3) * 2) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            my $h = $self->dxhack();
            $animation->setDy(((((((((-($h)) & 4294967295) ^ 2147483648) - 2147483648) + (int($h / 10))) & 4294967295) ^ 2147483648) - 2147483648));
        }
    return $self;
}


sub dxhack {
    my ($self) = @_;
    return $self->SUPER::dxhack(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dxhack');
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            return int((((($self->{height} * 2) & 4294967295) ^ 2147483648) - 2147483648) / 3);
        } else {
            return $self->{height};
        }
}


sub setFrame {
    my ($self, $frameIndex) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->setFrame($frameIndex);
        }
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return (((($self->{animationInterfaceArray}->[0]->getFrame()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return (((($self->{animationInterfaceArray}->[0]->getSize()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->previousFrame();
        }
}


sub setSequence {
    my ($self, $sequence) = @_;
    return $self->SUPER::setSequence(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSequence');
}


sub getSequence {
    my ($self) = @_;
    return $self->SUPER::getSequence(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSequence');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance();
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->nextFrame();
        }
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        my $size = scalar(@{$self->{animationInterfaceArray}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{animationInterfaceArray}->[$index]->paintXY($graphics, $x, $y);
        }
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        my $size = scalar(@{$self->{animationInterfaceArray}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{animationInterfaceArray}->[$index]->paintThreedXYZ($graphics, $x, $y, $z);
        }
}


sub getAnimationInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getAnimationInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationInterfaceArray');
        return $self->{animationInterfaceArray};
}


sub setAnimationInterfaceArray {
    my ($self, $animationInterfaceArray) = @_;
    return $self->SUPER::setAnimationInterfaceArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimationInterfaceArray');
        $self->{animationInterfaceArray} = $animationInterfaceArray;
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        if ($value >= 0 && $value < 101) {
            $self->{value} = $value;
            my $newDx = (((($self->{dx} + (int((((($value * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) / 100))) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{animationInterfaceArray}->[3]->setDx($newDx);
            my $customTextAnimation = ($self->{animationInterfaceArray}->[4]);
            $customTextAnimation->setText(("" . ($self->{value})));
            $customTextAnimation->setDx((((($newDx + (int($self->getThumbWidth() / 2)) - (int($customTextAnimation->getWidth() / 2))) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub setValue2 {
    my ($self, $thumbX) = @_;
    return $self->SUPER::setValue2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue2');
        my $usedThumbX = $thumbX;
        my $maxX = $self->{width};
        if ($thumbX >= $self->{dx} && $thumbX < (((($self->{dx} + $self->{width}) & 4294967295) ^ 2147483648) - 2147483648)) {
        } elsif ($thumbX < 0) {
            $usedThumbX = 0;
        } elsif ($thumbX > $maxX) {
            $usedThumbX = $maxX;
        }
        my $value = (((((int(((((100 * $usedThumbX) & 4294967295) ^ 2147483648) - 2147483648) / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648));
        if ($value > 100) {
            $value = 100;
        }
        $self->setValue($value);
}


sub getThumbDx {
    my ($self) = @_;
    return $self->SUPER::getThumbDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getThumbDx');
        return (((($self->{animationInterfaceArray}->[3]->getDx()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getThumbWidth {
    my ($self) = @_;
    return $self->SUPER::getThumbWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getThumbWidth');
        return (((($self->{animationInterfaceArray}->[3]->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getValue {
    my ($self) = @_;
    return $self->SUPER::getValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getValue');
        return $self->{value};
}


sub setFocus {
    my ($self, $hasFocus) = @_;
    return $self->SUPER::setFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFocus');
        $self->{hasFocus} = $hasFocus;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::text::CustomTextAnimation ();
use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();

1;

