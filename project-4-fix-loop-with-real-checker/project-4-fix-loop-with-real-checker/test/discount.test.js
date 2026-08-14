const { applyDiscount } = require('../src/discount');

test('20% off a $200 item costs $160', () => {
  expect(applyDiscount(200, 20)).toBe(160);
});

test('50% off an $80 item costs $40', () => {
  expect(applyDiscount(80, 50)).toBe(40);
});

test('0% off leaves the price unchanged', () => {
  expect(applyDiscount(50, 0)).toBe(50);
});
