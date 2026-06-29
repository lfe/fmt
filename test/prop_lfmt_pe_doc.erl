%%% @doc PropEr properties for {@link lfmt_pe_doc}.
-module(prop_lfmt_pe_doc).

-include_lib("proper/include/proper.hrl").

-export([prop_topo_ids/0]).

%% A1S1-4: ids are dense and assigned bottom-up, so every child id is strictly
%% less than its parent id (a free topological order).
prop_topo_ids() ->
    ?FORALL(
        Sym,
        lfmt_pe_gen:doc_sym(),
        begin
            {Root, B} = lfmt_pe_gen:build_sym(Sym, lfmt_pe_doc:new()),
            Dag = lfmt_pe_doc:freeze(B, Root),
            lists:all(
                fun(Id) ->
                    lists:all(fun(Child) -> Child < Id end, lfmt_pe_doc:children(Dag, Id))
                end,
                lists:seq(0, lfmt_pe_doc:size(Dag) - 1)
            )
        end
    ).
