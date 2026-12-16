# Acceptance Criteria – Booking and Cancellation

## HOSP-03 – Book an available appointment slot
- **Given** a patient has selected a doctor and an available appointment slot,
- **When** the patient confirms the booking,
- **Then** the system creates the appointment and displays a confirmation with the doctor, date, time, and booking reference.
- **Given** the selected slot has already been booked by another patient,
- **When** the patient attempts to confirm the booking,
- **Then** the system does not create a duplicate appointment, displays a “Slot no longer available” message, and refreshes the available slots. *(Required negative scenario)*
- **Given** the patient is not authenticated,
- **When** the patient attempts to confirm the booking,
- **Then** the system asks the patient to sign in before creating the appointment.

## HOSP-07 – Cancel an upcoming appointment
- **Given** the patient has an upcoming appointment that is eligible for cancellation,
- **When** the patient confirms cancellation,
- **Then** the appointment status changes to Cancelled and the slot is released according to hospital rules.
- **Given** the appointment is already completed or is outside the permitted cancellation window,
- **When** the patient attempts to cancel it,
- **Then** the system prevents cancellation and displays the applicable policy message.
- **Given** the patient views the appointment after successful cancellation,
- **When** the appointment details are opened,
- **Then** the Cancelled status is displayed.
