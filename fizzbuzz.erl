-module(fizzbuzz).
-author("chuck").

%% API
-export([fizzBuzz/0, fizzBuzz/1]).

fizzBuzz() ->
  fizzBuzz(0).

fizzBuzz(N) when N == 100 ->
  io:format("fizz buzz");

fizzBuzz(N) when (N rem 5) == 0 andalso (N rem 2)==0 ->
  io:format("fizz buzz ~p~n", [N]),
  fizzBuzz(N+1);

fizzBuzz(N) when (N rem 2) == 0 ->
  io:format("fizz ~p~n", [N]),
  fizzBuzz(N+1);

fizzBuzz(N) when (N rem 5) ==0 ->
  io:format("buzz ~p~n", [N]),
  fizzBuzz(N+1);

fizzBuzz(N) ->
  fizzBuzz(N+1).


