%% Erlang language test: records, maps, pattern matching, processes, and EUnit-style assertions.
-module(test).
-export([main/0]).

-record(user, {id :: pos_integer(), name :: binary(), role :: role()}).
-type role() :: admin | editor | viewer.
-type user() :: #user{}.

-spec role_label(role()) -> binary().
role_label(admin) -> <<"administrator">>;
role_label(editor) -> <<"editor">>;
role_label(viewer) -> <<"viewer">>.

-spec normalize_user(map()) -> user().
normalize_user(#{id := Id, name := Name, role := Role}) when is_integer(Id), Id > 0 ->
    #user{id = Id, name = unicode:characters_to_binary(Name), role = Role}.

-spec worker(pid(), user()) -> no_return().
worker(Parent, User) ->
    Parent ! {ready, User#user.id},
    receive
        {describe, From} ->
            From ! {description, io_lib:format("~s: ~s", [User#user.name, role_label(User#user.role)])},
            worker(Parent, User)
    end.

-spec main() -> ok.
main() ->
    Users = [
        normalize_user(#{id => 1, name => "Alice", role => admin}),
        normalize_user(#{id => 2, name => "Bob", role => editor}),
        normalize_user(#{id => 3, name => "Carol", role => viewer})
    ],
    Admins = [User || User <- Users, User#user.role =:= admin],
    true = length(Admins) =:= 1,
    true = role_label(editor) =:= <<"editor">>,
    Parent = self(),
    Pid = spawn(fun() -> worker(Parent, hd(Admins)) end),
    receive
        {ready, 1} -> ok
    after 1000 -> error(worker_timeout)
    end,
    Pid ! {describe, self()},
    receive
        {description, Description} -> io:format("~ts~n", [Description])
    after 1000 -> error(description_timeout)
    end,
    Summary = #{count => length(Users), roles => [U#user.role || U <- Users]},
    io:format("~p~n", [Summary]),
    exit(Pid, normal),
    ok.
