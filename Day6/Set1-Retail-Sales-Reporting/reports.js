// Day 6 - Set 1: Retail Sales Reporting (mongosh)
use('Day6_RetailMongo');
db.orders.drop();
db.orders.insertMany([
 {orderId:1001,customerId:1,city:'Chennai',orderDate:ISODate('2026-11-02'),items:[{product:'Wireless Mouse',category:'Accessories',qty:2,price:599},{product:'Keyboard',category:'Accessories',qty:1,price:999}]},
 {orderId:1002,customerId:1,city:'Chennai',orderDate:ISODate('2026-11-10'),items:[{product:'Monitor',category:'Electronics',qty:1,price:8999}]},
 {orderId:1003,customerId:1,city:'Chennai',orderDate:ISODate('2026-12-01'),items:[{product:'USB Hub',category:'Accessories',qty:2,price:799}]},
 {orderId:1004,customerId:1,city:'Chennai',orderDate:ISODate('2026-12-10'),items:[{product:'Laptop Stand',category:'Furniture',qty:1,price:1299},{product:'Webcam',category:'Electronics',qty:1,price:2499}]},
 {orderId:1005,customerId:2,city:'Mumbai',orderDate:ISODate('2026-11-05'),items:[{product:'Wireless Mouse',category:'Accessories',qty:3,price:599},{product:'USB Hub',category:'Accessories',qty:1,price:799}]},
 {orderId:1006,customerId:2,city:'Mumbai',orderDate:ISODate('2026-12-03'),items:[{product:'Monitor',category:'Electronics',qty:1,price:8999}]}
]);
// 1. Month-wise sales
db.orders.aggregate([
 {$unwind:'$items'},{$group:{_id:{$dateToString:{format:'%Y-%m',date:'$orderDate'}},sales:{$sum:{$multiply:['$items.qty','$items.price']}}}},
 {$sort:{_id:1}}
]);
// 2. Top products by revenue
db.orders.aggregate([
 {$unwind:'$items'},{$group:{_id:'$items.product',revenue:{$sum:{$multiply:['$items.qty','$items.price']}}}},
 {$sort:{revenue:-1}},{$limit:5}
]);
// 3. Average basket value by city
db.orders.aggregate([
 {$unwind:'$items'},{$group:{_id:{orderId:'$orderId',city:'$city'},basket:{$sum:{$multiply:['$items.qty','$items.price']}}}},
 {$group:{_id:'$_id.city',averageBasket:{$avg:'$basket'}}},{$sort:{averageBasket:-1}}
]);
