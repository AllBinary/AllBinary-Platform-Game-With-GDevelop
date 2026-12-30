# Generated Code Do Not Modify

# Scene-local 2D simplex noise for procedural terrain expressions. 
package org::allbinary::game::canvas::GDNoise2D;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $SKEW, 'java::lang::LazyStatic', sub { (sqrt(3) - 1.0) / 2.0 };
tie our $UNSKEW, 'java::lang::LazyStatic', sub { (3.0 - sqrt(3)) / 6.0 };
our $X = [1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0];
our $Y = [1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1];

sub _init_fields {
    my ($self) = @_;
    $self->{permutation} = [(0) x (256)];
    $self->{seed} = 0 unless exists $self->{seed};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->setSeed(0);
    return $self;
}


sub seed {
    my ($self) = @_;
        return $self->{seed};
}


sub setSeed {
    my ($self, $seed) = @_;
        $self->{seed} = $seed;
        my $random = 'java::util::Random'->new($seed);
        for (my $i = 0; $i < scalar(@{$self->{permutation}}); $i++) {
            my $j = $random->nextInt((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{permutation}->[$i] = $self->{permutation}->[$j];
            $self->{permutation}->[$j] = $i;
        }
}


sub contribution {
    my ($self, $i, $j, $x, $y) = @_;
        my $weight = 0.5 - $x * $x - $y * $y;
        if ($weight <= 0.0) {
            return 0.0;
        }
        my $gradient = do { use integer; $self->{permutation}->[((((($i + $self->{permutation}->[$j & 255]) & 4294967295) ^ 2147483648) - 2147483648)) & 255] % scalar(@{$org::allbinary::game::canvas::GDNoise2D::X}) };
        my $square = $weight * $weight;
        return $square * $square * ($x * $org::allbinary::game::canvas::GDNoise2D::X->[$gradient] + $y * $org::allbinary::game::canvas::GDNoise2D::Y->[$gradient]);
}


sub value {
    my ($self, $x, $y) = @_;
        my $skew = ($x + $y) * $org::allbinary::game::canvas::GDNoise2D::SKEW;
        my $i = java::lang::Object::jd2i(POSIX::floor($x + $skew));
        my $j = java::lang::Object::jd2i(POSIX::floor($y + $skew));
        my $unskew = ((((($i + $j) & 4294967295) ^ 2147483648) - 2147483648)) * $org::allbinary::game::canvas::GDNoise2D::UNSKEW;
        my $a = $x - $i + $unskew;
        my $b = $y - $j + $unskew;
        my $stepX = ($a > $b ? 1 : 0);
        my $stepY = ((((1 - $stepX) & 4294967295) ^ 2147483648) - 2147483648);
        my $far = 2 * $org::allbinary::game::canvas::GDNoise2D::UNSKEW - 1;
        my $total = $self->contribution($i, $j, $a, $b) + $self->contribution((((($i + $stepX) & 4294967295) ^ 2147483648) - 2147483648), (((($j + $stepY) & 4294967295) ^ 2147483648) - 2147483648), $a - $stepX + $org::allbinary::game::canvas::GDNoise2D::UNSKEW, $b - $stepY + $org::allbinary::game::canvas::GDNoise2D::UNSKEW) + $self->contribution((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($j + 1) & 4294967295) ^ 2147483648) - 2147483648), $a + $far, $b + $far);
        return java::lang::Object::jfmax(-1.0, java::lang::Object::jfmin(1.0, 70.0 * $total));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Random ();

1;

