#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=========================================="
echo "Testing Framework Error Detection Demo"
echo "=========================================="
echo

# Test 1: Syntax Error File
echo "TEST 1: File with Syntax Error (Missing Period)"
echo "---"
echo "File: syntax_error_test.pl"
echo
scryer-prolog -f -g run_tests syntax_error_test.pl 2>&1
EXIT_CODE=$?
echo "Exit code: $EXIT_CODE"
if [ "$EXIT_CODE" -eq 1 ]; then
  echo "✓ PASS: Syntax error detected with exit code 1"
else
  echo "✗ FAIL: Expected exit code 1, got $EXIT_CODE"
fi
echo

# Test 2: Passing Tests
echo "TEST 2: Valid File with Passing Tests"
echo "---"
echo "File: passing_test.pl"
echo
scryer-prolog -f -g run_tests passing_test.pl 2>&1
EXIT_CODE=$?
echo "Exit code: $EXIT_CODE"
if [ "$EXIT_CODE" -eq 0 ]; then
  echo "✓ PASS: All tests passed with exit code 0"
else
  echo "✗ FAIL: Expected exit code 0, got $EXIT_CODE"
fi
echo

# Test 3: Mixed Pass/Fail Tests
echo "TEST 3: Valid File with Mixed Pass/Fail Tests"
echo "---"
echo "File: example.pl"
echo
scryer-prolog -f -g run_tests example.pl 2>&1
EXIT_CODE=$?
echo "Exit code: $EXIT_CODE"
if [ "$EXIT_CODE" -eq 1 ]; then
  echo "✓ PASS: Tests ran with failures detected, exit code 1"
else
  echo "✗ FAIL: Expected exit code 1, got $EXIT_CODE"
fi
echo

# Test 4: Another Syntax Error
echo "TEST 4: File with Syntax Error (Missing Closing Paren)"
echo "---"
echo "File: missing_closing_paren.pl"
echo
scryer-prolog -f -g run_tests missing_closing_paren.pl 2>&1
EXIT_CODE=$?
echo "Exit code: $EXIT_CODE"
if [ "$EXIT_CODE" -eq 1 ]; then
  echo "✓ PASS: Syntax error detected with exit code 1"
else
  echo "✗ FAIL: Expected exit code 1, got $EXIT_CODE"
fi
echo

echo "=========================================="
echo "Test Summary"
echo "=========================================="
echo
echo "The testing framework now:"
echo "  • Detects when test files fail to load (syntax errors)"
echo "  • Shows clear RED error messages"
echo "  • Returns exit code 1 for file loading errors"
echo "  • Returns exit code 0 when all tests pass"
echo "  • Returns exit code 1 when any tests fail"
echo
