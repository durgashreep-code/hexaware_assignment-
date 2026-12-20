# ER Diagram – Hospital Patient Records

## Entities and Relationships

```text
Department
-----------
DepartmentID (PK)
DepartmentName
     |
     | 1
     |
     | M
Doctor
------
DoctorID (PK)
DoctorName
DepartmentID (FK)
     |
     | 1
     |
     | M
Visit
-----
VisitID (PK)
PatientID (FK)
DoctorID (FK)
VisitDate
Diagnosis
Prescription
     |
     | 1
     |
     | 1
Billing
-------
BillID (PK)
VisitID (FK)
BillAmount
Status

Patient
-------
PatientID (PK)
PatientName
Address
Phone
     |
     | 1
     |
     | M
Visit
