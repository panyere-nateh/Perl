# Objects in Perl
Object-oriented programming in Perl relies on three core parts: a package (the class), a reference (usually a hashref storing attributes), and the bless function (which ties that reference to the package). [1](https://perldoc.perl.org/perlootut)

Perl classes are usually saved with the ".pm" file extension, which stands for "Perl Module".

## Example
```perl
use strict; 
use warnings;

package Person {
    use overload '""' => 'stringify'; # helps us turn our objects into strings

    # constructing
    sub new {
        my ($class, %args) = @_;
        my $self = {
            name => $args{name} // 'Unknown', # "unknown" is a default value of the name attribute
            age   => $args{age}   // 0,
        };
        return bless $self, $class;
    }

    # string output
    sub stringify {
        my ($self) = @_;

        return sprintf("%s is a %d year old", $self->{name}, $self->{age}); # "%s" = string (name), "%d" = digit (age)
    }

    # accessor methods
    sub getName {
        my ($self) = @_;
        return $self->{name}
    }

    sub setName {
        my ($self, $n) = @_;
        $self->{name} = $n;
    }

    sub getAge {
        my ($self) = @_;
        return $self->{age}; 
    }

    sub setAge {
        my ($self, $a) = @_;
        $self->{age} = $a;
    }

    sub celebrateBirthday {
        my ($self) = @_;
        $self->{age}++; 
    }
}

# end your class file with 1, to designate it as "true". 
1; 
```
## String Methods
When working with objects, more often than not we want them to be readable and interpretable. A common method is applying the `overload` module (built-in Perl library), that allows us to use the `stringify` subroutine. [2](https://perlmaven.com/stringification-in-classic-perl-oop)

Given that we have a Date class:
```perl
use overload
    '""' => 'stringify';

sub stringify {
    my ($self) = @_;
    return sprintf 'Date(%s, %s, %s)', $self->year, $self->month, $self->day;
}
```

## Inheritance
In our first example we created a Person class. We can inherit the attributes of a Person class into a separate Student class. This follows the object design structure: "A Person *is a* student."

We use two keywords to implement inheritance: `use parent '<name of parent file>'` and `SUPER::new()`.

```perl
use lib '.'; # Perl looks at current folder (allows Parent to be read)
use strict; 
use warnings;

package Student {
    use parent 'Person'; #inherits person class (a student is a person)

    sub new {
        #Person.pm inherited attributes
        my ($class, %args) = @_;
        my $self = $class->SUPER::new(%args); # uses super to transfer the "person" module's attributes to this class

        #Student.pm specific attributes
        $self->{school} = $args{school} // 'Unknown';
        $self->{major} = $args{major} // 'Undecided';

        return $self;
    }

    sub stringify {
        my ($self) = @_;
        return $self->SUPER::stringify() . sprintf(" majoring in %s at %s.", $self->{major}, $self->{school}); 
    }

    #accessors
    sub get_school {
        my ($self) = @_;
        return $self->{school};
    }

    sub set_school {
        my ($self, $s) = @_;
        $self->{school} = $s;
    }

    sub get_major {
        my ($self) = @_;
        return $self->{major};
    }

    sub set_major {
        my ($self, $m) = @_;
        $self->{major} = $m;
    }
}

# end your class file with 1, to designate it as "true". 
1;
```


## References
[1] https://perldoc.perl.org/perlootut /
[2] https://perlmaven.com/stringification-in-classic-perl-oop 
