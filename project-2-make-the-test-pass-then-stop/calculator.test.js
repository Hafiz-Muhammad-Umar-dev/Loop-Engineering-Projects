const { add, subtract } = require('./calculator');

test('add(2, 3) equals 5', () => {
  expect(add(2, 3)).toBe(5);
});

test('add(10, 5) equals 15', () => {
  expect(add(10, 5)).toBe(15);
});

test('subtract(10, 4) equals 6', () => {
  expect(subtract(10, 4)).toBe(6);
});