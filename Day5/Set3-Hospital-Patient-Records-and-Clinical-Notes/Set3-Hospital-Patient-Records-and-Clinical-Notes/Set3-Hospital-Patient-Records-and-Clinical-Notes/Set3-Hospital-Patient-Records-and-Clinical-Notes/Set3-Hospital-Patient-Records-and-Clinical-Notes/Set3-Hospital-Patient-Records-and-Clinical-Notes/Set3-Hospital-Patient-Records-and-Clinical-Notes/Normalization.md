# Normalisation – Hospital Patient Records

## Original Problem
The hospital stores patient, doctor, department, visit, billing and clinical note details in one wide table.

This causes:
- Data redundancy
- Update anomalies
- Insertion anomalies
- Deletion anomalies

## Decomposition into 3NF

| Table | Purpose |
|---|---|
| Patient | Stores patient details |
| Department | Stores department details |
| Doctor | Stores doctor details |
| Visit | Stores visit and diagnosis details |
| Billing | Stores billing details |

## Functional Dependencies

- PatientID → PatientName, Address, Phone
- DepartmentID → DepartmentName
- DoctorID → DoctorName, DepartmentID
- VisitID → PatientID, DoctorID, VisitDate, Diagnosis, Prescription
- BillID → VisitID, BillAmount, Status

## Normalisation Steps

**1NF:** All columns contain atomic values.

**2NF:** Patient, doctor and department details are separated to avoid partial dependencies.

**3NF:** Department details are stored separately from doctor details to remove transitive dependencies.

## Conclusion
The database is divided into five related tables. This reduces duplication and improves data consistency.
