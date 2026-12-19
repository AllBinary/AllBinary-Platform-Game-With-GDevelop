#!/usr/bin/env escript
%%
%% Compiles the generated Erlang sources into .beam files.
%% Usage: escript build.escript SourceDir OutputDir FailOnError
%%
%% The generated module names are the Java class names without the package so all .beam files go in one ebin directory.

main([SourceDir, OutputDir, FailOnError]) ->
    compile_sources(SourceDir, OutputDir, FailOnError, []);
main([SourceDir, OutputDir, FailOnError, "module-only"]) ->
    compile_sources(SourceDir, OutputDir, FailOnError, ["application-converted", "application-support"]);
main(_) ->
    io:format(standard_error, "Usage: escript build.escript SourceDir OutputDir FailOnError [module-only]~n", []),
    halt(2).

compile_sources(SourceDir, OutputDir, FailOnError, ExcludedDirectories) ->
    ok = filelib:ensure_dir(filename:join(OutputDir, "ebin")),
    Excluded = lists:append([filelib:wildcard(filename:join([SourceDir, Directory, "**/*.erl"])) || Directory <- ExcludedDirectories]),
    Sources = lists:sort(filelib:wildcard(filename:join(SourceDir, "**/*.erl")) -- Excluded),
    Options = [{outdir, OutputDir}, debug_info, report_errors, report_warnings, return_errors],
    Failures = [Source || Source <- Sources, not compiled(compile:file(Source, Options))],
    io:format("Erlang modules compiled: ~p of ~p~n", [length(Sources) - length(Failures), length(Sources)]),
    report(Failures, FailOnError).

compiled({ok, _Module}) -> true;
compiled({ok, _Module, _Warnings}) -> true;
compiled(_) -> false.

report([], _FailOnError) ->
    halt(0);
report(Failures, FailOnError) ->
    io:format(standard_error, "Erlang build failures: ~p~n", [length(Failures)]),
    [io:format(standard_error, "  ~s~n", [Failure]) || Failure <- Failures],
    case FailOnError of
        "true" -> halt(1);
        _ -> halt(0)
    end.
