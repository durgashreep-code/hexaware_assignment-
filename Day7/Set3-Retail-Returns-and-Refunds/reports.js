// Day 7 Set 3 - MongoDB $lookup pipelines. Run in mongosh.
use('day7_retail_returns');
db.products.drop(); db.customers.drop(); db.stores.drop(); db.sales.drop(); db.returns.drop(); db.refunds.drop(); db.returnFeedback.drop();
db.products.insertMany([{_id:1,name:'Headphones'},{_id:2,name:'Keyboard'},{_id:3,name:'Backpack'},{_id:4,name:'Monitor'}]);
db.customers.insertMany([{_id:1,name:'Asha'},{_id:2,name:'Bala'},{_id:3,name:'Chitra'},{_id:4,name:'Dinesh'}]);
db.stores.insertMany([{_id:1,name:'Chennai Central',region:'South'},{_id:2,name:'Bengaluru Mall',region:'South'},{_id:3,name:'Mumbai High Street',region:'West'},{_id:4,name:'Pune Plaza',region:'West'}]);
db.sales.insertMany([{_id:1,productId:1,customerId:1,storeId:1,quantity:10},{_id:2,productId:1,customerId:2,storeId:1,quantity:10},{_id:3,productId:2,customerId:1,storeId:2,quantity:20},{_id:4,productId:3,customerId:3,storeId:3,quantity:10},{_id:5,productId:4,customerId:4,storeId:4,quantity:5},{_id:6,productId:2,customerId:2,storeId:1,quantity:10}]);
db.returns.insertMany([{_id:1,saleId:1,reason:'Defective'},{_id:2,saleId:2,reason:'Changed mind'},{_id:3,saleId:3,reason:'Damaged'},{_id:4,saleId:5,reason:'Wrong item'}]);
db.refunds.insertMany([{_id:1,returnId:1,amount:1200},{_id:2,returnId:3,amount:800},{_id:3,returnId:4,amount:2500}]);
db.returnFeedback.insertMany([{_id:1,returnId:1,rating:2,comment:'Not working'},{_id:2,returnId:2,rating:3,comment:'Late response'},{_id:3,returnId:3,rating:1,comment:'Damaged on arrival'}]);
// 1. Returns joined to feedback and refunds.
db.returns.aggregate([{$lookup:{from:'returnFeedback',localField:'_id',foreignField:'returnId',as:'feedback'}},{$lookup:{from:'refunds',localField:'_id',foreignField:'returnId',as:'refunds'}},{$project:{reason:1,feedback:1,refunds:1}}]);
// 2. Customers with their sales and return details.
db.customers.aggregate([{$lookup:{from:'sales',localField:'_id',foreignField:'customerId',as:'sales'}},{$unwind:{path:'$sales',preserveNullAndEmptyArrays:true}},{$lookup:{from:'returns',localField:'sales._id',foreignField:'saleId',as:'sales.returnDocs'}},{$group:{_id:'$_id',customer:{$first:'$name'},sales:{$push:'$sales'}}}]);
// 3. Stores with refunds, grouped by store after lookup chain.
db.stores.aggregate([{$lookup:{from:'sales',localField:'_id',foreignField:'storeId',as:'sales'}},{$unwind:{path:'$sales',preserveNullAndEmptyArrays:true}},{$lookup:{from:'returns',localField:'sales._id',foreignField:'saleId',as:'returnDocs'}},{$unwind:{path:'$returnDocs',preserveNullAndEmptyArrays:true}},{$lookup:{from:'refunds',localField:'returnDocs._id',foreignField:'returnId',as:'refundDocs'}},{$unwind:{path:'$refundDocs',preserveNullAndEmptyArrays:true}},{$group:{_id:'$_id',store:{$first:'$name'},refundTotal:{$sum:{$ifNull:['$refundDocs.amount',0]}}}}]);
