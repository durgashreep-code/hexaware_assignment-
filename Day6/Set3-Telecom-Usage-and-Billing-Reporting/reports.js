// Day 6 - Set 3: Telecom Usage and Billing Reporting (mongosh)
use('Day6_TelecomMongo');
db.usage_events.drop();
db.usage_events.insertMany([
 {eventId:1,subscriberId:1,eventTime:ISODate('2026-12-01T09:10:00Z'),durationSeconds:300,dataMB:120,cellTower:'TOWER-A'},
 {eventId:2,subscriberId:1,eventTime:ISODate('2026-12-01T09:45:00Z'),durationSeconds:480,dataMB:80,cellTower:'TOWER-A'},
 {eventId:3,subscriberId:2,eventTime:ISODate('2026-12-02T11:00:00Z'),durationSeconds:1200,dataMB:450,cellTower:'TOWER-B'},
 {eventId:4,subscriberId:2,eventTime:ISODate('2026-12-02T12:00:00Z'),durationSeconds:600,dataMB:620,cellTower:'TOWER-B'},
 {eventId:5,subscriberId:3,eventTime:ISODate('2026-12-03T13:00:00Z'),durationSeconds:900,dataMB:300,cellTower:'TOWER-C'},
 {eventId:6,subscriberId:4,eventTime:ISODate('2026-12-04T15:00:00Z'),durationSeconds:1800,dataMB:1200,cellTower:'TOWER-A'},
 {eventId:7,subscriberId:4,eventTime:ISODate('2026-12-04T16:00:00Z'),durationSeconds:1500,dataMB:1500,cellTower:'TOWER-D'},
 {eventId:8,subscriberId:6,eventTime:ISODate('2026-12-06T18:00:00Z'),durationSeconds:1080,dataMB:2000,cellTower:'TOWER-B'}
]);
// 1. Usage grouped by hour
db.usage_events.aggregate([
 {$group:{_id:{$dateToString:{format:'%Y-%m-%d %H:00',date:'$eventTime'}},sessions:{$sum:1},totalDataMB:{$sum:'$dataMB'}}},
 {$sort:{_id:1}}
]);
// 2. Average session length
db.usage_events.aggregate([
 {$group:{_id:null,averageSessionSeconds:{$avg:'$durationSeconds'},sessionCount:{$sum:1}}}
]);
// 3. Busiest cell tower
db.usage_events.aggregate([
 {$group:{_id:'$cellTower',eventCount:{$sum:1},totalDataMB:{$sum:'$dataMB'}}},
 {$sort:{eventCount:-1,totalDataMB:-1}},{$limit:1}
]);
