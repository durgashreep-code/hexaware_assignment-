// Day 8 - Set 2: MongoDB atomic airline seat booking
// Requires a replica set or sharded cluster for multi-document transactions.
use('day8_airline_booking');
db.seats.drop();
db.bookings.drop();
db.seats.insertMany([
 {_id:'HX101-1A',flightNo:'HX101',seatNo:'1A',status:'AVAILABLE'},
 {_id:'HX101-1B',flightNo:'HX101',seatNo:'1B',status:'AVAILABLE'},
 {_id:'HX202-1A',flightNo:'HX202',seatNo:'1A',status:'AVAILABLE'}
]);

const session=db.getMongo().startSession();
const sessionDb=session.getDatabase('day8_airline_booking');
try {
 session.startTransaction();
 const seatId='HX101-1A';
 const passenger='Durgashree';
 const fare=6500;
 const seat=sessionDb.seats.findOne({_id:seatId,status:'AVAILABLE'});
 if(!seat) throw new Error('Seat is unavailable.');
 const update=sessionDb.seats.updateOne(
  {_id:seatId,status:'AVAILABLE'},
  {$set:{status:'BOOKED',bookedBy:passenger}}
 );
 if(update.modifiedCount!==1) throw new Error('Seat was taken by another booking.');
 sessionDb.bookings.insertOne({
  flightNo:seat.flightNo,seatNo:seat.seatNo,passenger,fare,
  bookedAt:new Date(),status:'CONFIRMED'
 });
 session.commitTransaction();
 print('Booking transaction committed.');
} catch(error) {
 session.abortTransaction();
 print('Booking transaction aborted: '+error.message);
} finally {
 session.endSession();
}
print('Seats:');
printjson(db.seats.find().toArray());
print('Bookings:');
printjson(db.bookings.find().toArray());
