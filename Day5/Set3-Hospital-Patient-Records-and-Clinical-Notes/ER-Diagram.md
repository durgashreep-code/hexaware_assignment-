# ER Diagram – Hospital Patient Records

## Entities and Relationships

```text
Department (1) -------- (M) Doctor
Doctor     (1) -------- (M) Visit
Patient    (1) -------- (M) Visit
Visit      (1) -------- (1) PatientBilling
```

## Main Attributes

- **Patient:** PatientID (PK), PatientName, Address, Phone, insurance_id
- **Department:** DepartmentID (PK), DepartmentName
- **Doctor:** DoctorID (PK), DoctorName, DepartmentID (FK)
- **Visit:** VisitID (PK), PatientID (FK), DoctorID (FK), VisitDate, Diagnosis, Prescription
- **PatientBilling:** BillID (PK), VisitID (FK), BillAmount, Status

## Relationships

1. One department can have many doctors.
2. One doctor can handle many visits.
3. One patient can have many visits.
4. Each visit has one billing record.

## Three Assumptions

1. Each patient has a unique PatientID and phone number.
2. Each doctor belongs to one department.
3. Each visit has one billing record; clinical notes are stored separately in MongoDB.
