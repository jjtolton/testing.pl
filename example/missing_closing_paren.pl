:- use_module(testing).

test("test with unclosed paren", (
    true
% Missing closing paren here

test("another test", true).
