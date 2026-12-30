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

package org::allbinary::game::configuration::persistance::JSONPersistance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::persistance::BasicPersitance';

our $JSON_ = "JSON ";

sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub new {
    my ($class, $recordId) = @_;
    my $self = $class->SUPER::new($recordId);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getRecordId {
    my ($self, $client) = @_;
    return $self->SUPER::getRecordId(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::getRecordId');
        return 'org::allbinary::game::configuration::persistance::JSONPersistance'->recordName($self->SUPER::getRecordId($client));
}


sub recordName {
    my ($class, $fullName) = @_;
        if (length($fullName) <= 32) {
            return $fullName;
        }
        my $suffix = sprintf("%x", (java::lang::Object::jhash($fullName)) & 4294967295);
        return (((31 - length($suffix)) <= length($fullName) && (31 - length($suffix)) >= 0 ? substr($fullName, 0, (31 - length($suffix))) : java::lang::Object::jsubstring($fullName, 0, (31 - length($suffix)))) // 'null') . "_" . ($suffix // 'null');
}


# throws Exception
sub loadAll_j1 {
    my ($self, $abeClientInformation) = @_;
        $self->loadAll($abeClientInformation, 1);
}


# throws Exception
sub loadAll_j2 {
    my ($self, $abeClientInformation, $size) = @_;
        my $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
        my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{persistanceStrings}->{NUMBER_OF_RECORDS})->appendint($recordEnum->numRecords())), $self, $self->{persistanceStrings}->{LOAD_ALL});
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $byteArrayInputStream = undef;
        my $inputStream = undef;
        my $value = undef;
        my $id = 0;
        while ($recordEnum->hasNextElement()) {
            $id = $recordEnum->nextRecordId();
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer->append($org::allbinary::game::configuration::persistance::JSONPersistance::JSON_)->append($self->{persistanceStrings}->{LOADING_ID})->appendint($id)), $self, $self->{persistanceStrings}->{LOAD_ALL});
            $byteArrayInputStream = 'java::io::ByteArrayInputStream'->new($self->{tsUtil}->getRecord($recordStore, $id));
            $inputStream = 'java::io::DataInputStream'->new($byteArrayInputStream);
            for (my $index = 0; $index < $size; $index++) {
                $value = $inputStream->readUTF();
                $self->{logUtil}->putF($value, $self, $self->{persistanceStrings}->{LOAD_ALL});
                $self->{valueList}->add($value);
            }
            $self->{idList}->add($smallIntegerSingletonFactory->getAt($id));
        }
        $recordStore->closeRecordStore();
}

sub loadAll {
    my ($invocant, @arguments) = @_;
    return loadAll_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return loadAll_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::loadAll(@arguments) if __PACKAGE__->can('SUPER::loadAll');
    die "No method loadAll takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub save {
    my ($self, $abeClientInformation, $stringAsJSON) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::save');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($org::allbinary::game::configuration::persistance::JSONPersistance::JSON_)->append($self->{persistanceStrings}->{SAVING})->append($stringAsJSON)), $self, $self->{commonStrings}->{SAVE});
        my $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
        my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
        my $outputStream = 'java::io::DataOutputStream'->new($byteArrayOutputStream);
        $outputStream->writeUTF($stringAsJSON);
        my $savedGameBytes = $byteArrayOutputStream->toByteArray();
        try {
            my $records = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 0);
            try {
                if ($records->hasNextElement()) {
                    $recordStore->setRecord($records->nextRecordId(), $savedGameBytes, 0, scalar(@{$savedGameBytes}));
                } else {
                    $recordStore->addRecord($savedGameBytes, 0, scalar(@{$savedGameBytes}));
                }
            } catch ($exception) { die $exception; } finally {
                $records->destroy();
            }
        } catch ($exception) { die $exception; } finally {
            $recordStore->closeRecordStore();
        }
}


sub getJSONAsString {
    my ($self) = @_;
    return $self->SUPER::getJSONAsString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getJSONAsString');
        if ($self->{valueList}->size() > 0) {
            return $self->{valueList}->get(0);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::DataInputStream ();
use java::io::DataOutputStream ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::game::configuration::persistance::BasicPersitance ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();

1;

