// Day 7 Set 2 - MongoDB $lookup pipelines. Run in mongosh.
use('day7_bank');
db.customers.drop(); db.branches.drop(); db.loans.drop(); db.repayments.drop();
db.customers.insertMany([{_id:1,name:'Ananya'},{_id:2,name:'Bharat'},{_id:3,name:'Charan'},{_id:4,name:'Divya'},{_id:5,name:'Farah'}]);
db.branches.insertMany([{_id:1,name:'Chennai Central'},{_id:2,name:'Bengaluru East'},{_id:3,name:'Mumbai West'},{_id:4,name:'Pune North'}]);
db.loans.insertMany([
 {_id:201,customerId:1,branchId:1,principal:500000,installmentsMissed:4,loanDate:new Date('2025-01-01')},
 {_id:202,customerId:2,branchId:1,principal:300000,installmentsMissed:0,loanDate:new Date('2025-03-01')},
 {_id:203,customerId:3,branchId:2,principal:700000,installmentsMissed:2,loanDate:new Date('2024-08-01')},
 {_id:204,customerId:1,branchId:2,principal:250000,installmentsMissed:5,loanDate:new Date('2025-06-01')},
 {_id:205,customerId:4,branchId:3,principal:900000,installmentsMissed:0,loanDate:new Date('2026-01-01')}
]);
db.repayments.insertMany([
 {_id:1,loanId:201,repaymentDate:new Date('2026-08-10'),amount:10000},
 {_id:2,loanId:201,repaymentDate:new Date('2026-09-10'),amount:10000},
 {_id:3,loanId:202,repaymentDate:new Date('2026-12-10'),amount:12000},
 {_id:4,loanId:203,repaymentDate:new Date('2026-10-10'),amount:15000},
 {_id:5,loanId:204,repaymentDate:new Date('2026-07-01'),amount:8000},
 {_id:6,loanId:205,repaymentDate:new Date('2026-12-01'),amount:20000}
]);
// 1. Loans with customer and branch documents.
db.loans.aggregate([{$lookup:{from:'customers',localField:'customerId',foreignField:'_id',as:'customer'}},{$unwind:'$customer'},{$lookup:{from:'branches',localField:'branchId',foreignField:'_id',as:'branch'}},{$unwind:'$branch'},{$project:{principal:1,installmentsMissed:1,'customer.name':1,'branch.name':1}}]);
// 2. Loans with all repayments.
db.loans.aggregate([{$lookup:{from:'repayments',localField:'_id',foreignField:'loanId',as:'repayments'}},{$project:{principal:1,repayments:1}}]);
// 3. Each loan with its latest repayment only (pipeline lookup + sort + limit).
db.loans.aggregate([{$lookup:{from:'repayments',let:{loanKey:'$_id'},pipeline:[{$match:{$expr:{$eq:['$loanId','$$loanKey']}}},{$sort:{repaymentDate:-1}},{$limit:1}],as:'lastRepayment'}},{$project:{principal:1,lastRepayment:1}}]);
