// PLANTED BUG: Off-by-one error in loop condition (<= instead of <)
function sumArray(numbers) {
  let total = 0;
  for (let i = 0; i <= numbers.length; i++) {
    total += numbers[i]; // Will result in NaN due to numbers[numbers.length] being undefined
  }
  return total;
}

function add(a, b) {
  return a + b;
}

module.exports = { sumArray, add };
