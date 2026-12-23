import React from 'react';
import { fireEvent, render } from '@testing-library/react';
import { expect, test } from 'vitest';
import App from './App';

const cells = container => container.querySelectorAll('.cell');
const press = (key, options) => fireEvent.keyDown(document.body, { key, ...options });

test('renders a 3x3 board', () => {
  const { container } = render(<App />);
  expect(cells(container)).toHaveLength(9);
});

test('enters and clears a value in the selected cell', () => {
  const { container } = render(<App />);
  const cell = cells(container)[0];
  fireEvent.click(cell);
  expect(cell).toHaveClass('selected');
  press('3');
  expect(cell).toHaveTextContent('3');
  press('Backspace');
  expect(cell).toHaveTextContent('');
});

test('moves the selection with arrow keys', () => {
  const { container } = render(<App />);
  fireEvent.click(cells(container)[0]);
  press('ArrowRight');
  expect(cells(container)[1]).toHaveClass('selected');
});
