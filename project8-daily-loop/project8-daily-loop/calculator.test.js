const assert = require('assert');
const { add, subtract } = require('./calculator');

try {
  assert.strictEqual(add(2, 3), 5);
  assert.strictEqual(subtract(5, 2), 3);
  console.log('PASS');
  process.exit(0);
} catch (err) {
  console.error('FAIL:', err.message);
  process.exit(1);
}
