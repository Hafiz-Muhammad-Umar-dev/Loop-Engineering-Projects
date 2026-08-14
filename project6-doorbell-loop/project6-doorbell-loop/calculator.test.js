const assert = require('assert');
const { sumArray, add } = require('./calculator');

try {
  assert.strictEqual(add(2, 3), 5, 'add(2, 3) should equal 5');
  assert.strictEqual(sumArray([1, 2, 3]), 6, 'sumArray([1, 2, 3]) should equal 6');

  console.log('PASS');
  process.exit(0);
} catch (err) {
  console.error('FAIL:', err.message);
  process.exit(1);
}
