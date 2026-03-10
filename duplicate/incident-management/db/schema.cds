using { cuid, managed, sap.common.CodeList } from '@sap/cds/common';

namespace incident;

entity Incidents : cuid, managed {
    key ID        : UUID;
        title     : String;
        status    : String;
        priority  : String;
        createdAt : Timestamp;
        customer  : Association to Customers;

}

entity Customers : managed {
    key ID    : UUID;
        name  : String;
        email : String;
        phone : PhoneNumber;
        incidents : Association to many Incidents on incidents.customer = $self;
        creditCardNo :String(16) @assert.format: '^[1-9]\d{15}';
        addresses : Composition of many Addresses on addresses.customer = $self;
}

entity Addresses : cuid, managed {
    customer      : Association to Customers;
    city          : String;
    postCode      : String;
    streetAddress : String;
}
entity Status : CodeList {
    key code: String enum {
        new ='N';
        assigned = 'A';
        in_process = 'I';
        on_hold = 'H';
        resolved = 'R';
        closed = 'C';
    };
    criticality : Integer;
    
}
entity Urgency : CodeList {
    key code: String enum{
        high = 'H';
        medium = 'M';
        low = 'L';
    };
}
type EMailAddress : String;
type PhoneNumber : String;