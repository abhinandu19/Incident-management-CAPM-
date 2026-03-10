
using incident from '../db/schema';

service IncidentService {
  entity Incidents as projection on incident.Incidents;
  entity Customers as projection on incident.Customers;

}
annotate IncidentService.Incidents with @odata.draft.enabled; 
annotate IncidentService with @(requires: 'support');
// service used administrators //
service AdminService {
    entity Customers as projection on incident.Customers;
    entity Incidents as projection on incident.Incidents;
}
