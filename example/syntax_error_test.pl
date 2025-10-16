:- use_module(testing).

test("this should work", true).

% Syntax error: missing period
test("this has syntax error", true)

test("another test", false).
