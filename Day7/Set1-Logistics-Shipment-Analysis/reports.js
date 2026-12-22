// Day 7 Set 1 - MongoDB $lookup pipelines. Run in mongosh after switching to day7_logistics.
use('day7_logistics');
db.customers.drop(); db.carriers.drop(); db.shipments.drop(); db.deliveryEvents.drop();
db.customers.insertMany([{_id:1,name:'Apex Retail'},{_id:2,name:'BlueSky Foods'},{_id:3,name:'City Mart'},{_id:4,name:'Delta Stores'}]);
db.carriers.insertMany([{_id:1,name:'FastTrack'},{_id:2,name:'RoadRunner'},{_id:3,name:'SkyShip'}]);
db.shipments.insertMany([
 {_id:101,customerId:1,carrierId:1,originHub:'Chennai',destinationHub:'Bengaluru',shipDate:new Date('2026-12-01'),deliveryDate:new Date('2026-12-05'),shippingCost:850,status:'Delivered'},
 {_id:102,customerId:2,carrierId:2,originHub:'Bengaluru',destinationHub:'Mumbai',shipDate:new Date('2026-12-02'),deliveryDate:new Date('2026-12-04'),shippingCost:1200,status:'Delivered'},
 {_id:103,customerId:1,carrierId:1,originHub:'Chennai',destinationHub:'Mumbai',shipDate:new Date('2026-12-03'),deliveryDate:new Date('2026-12-09'),shippingCost:950,status:'Delayed'},
 {_id:104,customerId:3,carrierId:3,originHub:'Mumbai',destinationHub:'Chennai',shipDate:new Date('2026-12-04'),deliveryDate:new Date('2026-12-06'),shippingCost:1500,status:'Delivered'},
 {_id:105,customerId:4,carrierId:2,originHub:'Bengaluru',destinationHub:'Chennai',shipDate:new Date('2026-12-05'),deliveryDate:null,shippingCost:700,status:'InTransit'}
]);
db.deliveryEvents.insertMany([
 {_id:1,shipmentId:101,eventType:'PickedUp',eventDate:new Date('2026-12-01')},
 {_id:2,shipmentId:101,eventType:'Delivered',eventDate:new Date('2026-12-05')},
 {_id:3,shipmentId:103,eventType:'PickedUp',eventDate:new Date('2026-12-03')},
 {_id:4,shipmentId:103,eventType:'Delivered',eventDate:new Date('2026-12-09')}
]);
// 1. Shipments with delivery events.
db.shipments.aggregate([{$lookup:{from:'deliveryEvents',localField:'_id',foreignField:'shipmentId',as:'events'}},{$project:{_id:1,status:1,destinationHub:1,events:1}}]);
// 2. Customers with their shipments.
db.customers.aggregate([{$lookup:{from:'shipments',localField:'_id',foreignField:'customerId',as:'shipments'}},{$project:{name:1,shipmentCount:{$size:'$shipments'},shipments:1}}]);
// 3. Carriers with delay statistics (unwind and group after lookup).
db.carriers.aggregate([{$lookup:{from:'shipments',localField:'_id',foreignField:'carrierId',as:'shipments'}},{$unwind:{path:'$shipments',preserveNullAndEmptyArrays:true}},{$group:{_id:'$_id',carrier:'$name',shipmentCount:{$sum:{$cond:[{$ifNull:['$shipments._id',false]},1,0]}},averageTransitDays:{$avg:{$cond:[{$and:[{$ne:['$shipments.deliveryDate',null]},{$ne:[{$type:'$shipments.deliveryDate'},'missing']}]},{$dateDiff:{startDate:'$shipments.shipDate',endDate:'$shipments.deliveryDate',unit:'day'}},null]}}}}]);
