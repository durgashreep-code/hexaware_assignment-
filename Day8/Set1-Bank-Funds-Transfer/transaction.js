// MongoDB multi-document funds transfer. Requires replica set or sharded cluster.
use('day8_bank_transfer');
db.accounts.drop();
db.transferLog.drop();
db.accounts.insertMany([
 {_id:101,holder:'Asha',balance:10000,status:'ACTIVE'},
 {_id:102,holder:'Bala',balance:5000,status:'ACTIVE'},
 {_id:103,holder:'Charan',balance:2000,status:'BLOCKED'}
]);
const session=db.getMongo().startSession();
const sessionDb=session.getDatabase('day8_bank_transfer');
try {
 session.startTransaction();
 const from=sessionDb.accounts.findOne({_id:101,status:'ACTIVE'});
 const to=sessionDb.accounts.findOne({_id:102,status:'ACTIVE'});
 const amount=1200;
 if(!from||!to) throw new Error('Account missing or inactive.');
 if(amount<=0) throw new Error('Amount must be positive.');
 if(from.balance<amount) throw new Error('Insufficient balance.');
 const debit=sessionDb.accounts.updateOne(
  {_id:101,status:'ACTIVE',balance:{$gte:amount}},{$inc:{balance:-amount}});
 if(debit.modifiedCount!==1) throw new Error('Debit failed.');
 const credit=sessionDb.accounts.updateOne(
  {_id:102,status:'ACTIVE'},{$inc:{balance:amount}});
 if(credit.modifiedCount!==1) throw new Error('Credit failed.');
 sessionDb.transferLog.insertOne({
  fromAccount:101,toAccount:102,amount,status:'SUCCESS',transferredAt:new Date()
 });
 session.commitTransaction();
 print('MongoDB transfer committed.');
} catch(error) {
 session.abortTransaction();
 print('MongoDB transfer rolled back: '+error.message);
} finally {
 session.endSession();
}
print('Final accounts:');
printjson(db.accounts.find().sort({_id:1}).toArray());
print('Transfer log:');
printjson(db.transferLog.find().toArray());
