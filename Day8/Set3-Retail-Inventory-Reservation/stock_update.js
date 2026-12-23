// Day 8 – Set 3: Retail Inventory Reservation
// MongoDB 8.0 – single-document atomic stock update using $inc.
// Run in mongosh. A single-document update is atomic.

use("day8_retail_inventory");

db.products.drop();

db.products.insertMany([
  { _id: 101, name: "Wireless Mouse", category: "Electronics", stockQty: 25, unitPrice: 650 },
  { _id: 102, name: "Keyboard", category: "Electronics", stockQty: 12, unitPrice: 1200 },
  { _id: 103, name: "Headphones", category: "Electronics", stockQty: 8, unitPrice: 1800 },
  { _id: 201, name: "Electric Kettle", category: "Home Appliances", stockQty: 18, unitPrice: 1450 }
]);

// Reserve 3 units only if sufficient stock exists.
// The filter and $inc are applied atomically to this product document.
const reserveResult = db.products.updateOne(
  { _id: 101, stockQty: { $gte: 3 } },
  { $inc: { stockQty: -3 } }
);

print("Reservation update result:");
printjson(reserveResult);

if (reserveResult.modifiedCount === 1) {
  print("Stock reserved successfully.");
} else {
  print("Reservation failed: product missing or insufficient stock.");
}

// Attempt an intentionally excessive reservation.
// The stock remains unchanged because the filter does not match.
const beforeFailedAttempt = db.products.findOne({ _id: 103 }).stockQty;

const failedResult = db.products.updateOne(
  { _id: 103, stockQty: { $gte: 999 } },
  { $inc: { stockQty: -999 } }
);

const afterFailedAttempt = db.products.findOne({ _id: 103 }).stockQty;

print("Insufficient-stock attempt:");
printjson(failedResult);
printjson({
  stockBefore: beforeFailedAttempt,
  stockAfter: afterFailedAttempt,
  rollbackNotNeeded: beforeFailedAttempt === afterFailedAttempt
});

// Display final inventory.
print("Final product stock:");
db.products.find({}, { _id: 1, name: 1, stockQty: 1 }).sort({ _id: 1 }).forEach(printjson);
