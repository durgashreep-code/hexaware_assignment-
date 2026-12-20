# Normalisation – Hospital Patient Records

## Original Problem
The hospital stores patient, address, doctor, department, visit date, diagnosis, prescription, bill amount and notes in one wide table.

This can cause:
- **Insert anomaly:** a department cannot be recorded easily before a doctor or visit exists.
- **Update anomaly:** changing a department name in many rows can create inconsistent values.
- **Delete anomaly:** deleting the only visit for a doctor may also remove the only stored copy of doctor details.

## Decomposition into 3NF

| Table | Data stored |
|---|---|
| Patient | Patient details and insurance ID |
| Department | Department details |
| Doctor | Doctor details and department reference |
| Visit | Patient, doctor, date, diagnosis and prescription |
| Billing | Bill amount and status for a visit |

## Functional Dependencies

- PatientID → PatientName, Address, Phone, insurance_id
- DepartmentID → DepartmentName
- DoctorID → DoctorName, DepartmentID
- VisitID → PatientID, DoctorID, VisitDate, Diagnosis, Prescription
- BillID → VisitID, BillAmount, Status

## Normalisation Steps

1. **1NF:** Keep each field atomic; do not store multiple values in one column.
2. **2NF:** Use a single-column primary key for each entity and move patient, doctor and department details into their own tables.
3. **3NF:** Store DepartmentName only in Department and reference it from Doctor using DepartmentID. Store billing details separately and reference VisitID.

## Conclusion
The five related tables reduce repeated data and improve consistency. MongoDB stores clinical notes separately because their fields can vary between note types.
