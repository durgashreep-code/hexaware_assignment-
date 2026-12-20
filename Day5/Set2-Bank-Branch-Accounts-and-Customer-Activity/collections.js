// Set 2: Bank Branch Accounts and Customer Activity
// Run in mongosh.

use BankActivityDB

// A capped collection keeps a fixed number of documents.
// max: 20 retains the latest 20 inserted login events.
db.createCollection("customer_login_logs", {
  capped: true,
  size: 100000,
  max: 20
});

// Insert 20 sample login events.
db.customer_login_logs.insertMany([
  { customerId: 1, event: "login", device: "Android", loginTime: ISODate("2026-12-01T08:00:00Z") },
  { customerId: 2, event: "login", device: "iPhone", loginTime: ISODate("2026-12-01T08:10:00Z") },
  { customerId: 1, event: "login", device: "Web", loginTime: ISODate("2026-12-02T08:00:00Z") },
  { customerId: 3, event: "login", device: "Android", loginTime: ISODate("2026-12-02T08:15:00Z") },
  { customerId: 1, event: "login", device: "Android", loginTime: ISODate("2026-12-03T08:00:00Z") },
  { customerId: 4, event: "login", device: "Web", loginTime: ISODate("2026-12-03T08:20:00Z") },
  { customerId: 2, event: "login", device: "Android", loginTime: ISODate("2026-12-04T08:10:00Z") },
  { customerId: 1, event: "login", device: "iPhone", loginTime: ISODate("2026-12-04T08:00:00Z") },
  { customerId: 3, event: "login", device: "Web", loginTime: ISODate("2026-12-05T08:15:00Z") },
  { customerId: 1, event: "login", device: "Android", loginTime: ISODate("2026-12-05T08:00:00Z") },
  { customerId: 4, event: "login", device: "Android", loginTime: ISODate("2026-12-06T08:20:00Z") },
  { customerId: 2, event: "login", device: "Web", loginTime: ISODate("2026-12-06T08:10:00Z") },
  { customerId: 1, event: "login", device: "Web", loginTime: ISODate("2026-12-07T08:00:00Z") },
  { customerId: 3, event: "login", device: "iPhone", loginTime: ISODate("2026-12-07T08:15:00Z") },
  { customerId: 1, event: "login", device: "Android", loginTime: ISODate("2026-12-08T08:00:00Z") },
  { customerId: 4, event: "login", device: "Web", loginTime: ISODate("2026-12-08T08:20:00Z") },
  { customerId: 2, event: "login", device: "iPhone", loginTime: ISODate("2026-12-09T08:10:00Z") },
  { customerId: 1, event: "login", device: "Android", loginTime: ISODate("2026-12-09T08:00:00Z") },
  { customerId: 3, event: "login", device: "Web", loginTime: ISODate("2026-12-10T08:15:00Z") },
  { customerId: 1, event: "login", device: "iPhone", loginTime: ISODate("2026-12-10T08:00:00Z") }
]);

// View all retained login events.
db.customer_login_logs.find();

// Latest five login events for customer 1.
db.customer_login_logs.find({ customerId: 1 }).sort({ $natural: -1 }).limit(5);
