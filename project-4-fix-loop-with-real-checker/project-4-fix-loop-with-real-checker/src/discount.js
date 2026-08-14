// Discount calculator — has a real bug: it subtracts percentOff as a flat
// number instead of computing what percentOff% of price actually is.

function applyDiscount(price, percentOff) {
  // BUG: treats percentOff as a flat dollar amount to subtract, instead of
  // computing (price * percentOff / 100) and subtracting that.
  return price - percentOff;
}

module.exports = { applyDiscount };
