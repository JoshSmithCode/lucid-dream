open Lwt.Syntax
open Db_schema
open Petrol

let connection_url = "postgresql://postgres:postgres@host.docker.internal:5432/ocaml_blog"

let run_migrations () = 
  match%lwt Caqti_lwt_unix.connect (Uri.of_string connection_url) with
    | Error e -> 
        print_endline ("Migration failed: " ^ Caqti_error.show e);
        Lwt.return_unit
    | Ok conn ->
        let* result = VersionedSchema.initialise Db.schema conn in
        match result with
        | Error e -> 
            let error_msg = 
                match e with
                | `Newer_version_than_supported _ -> "Database version is newer than supported"
                | #Caqti_error.t as caqti_err -> Caqti_error.show caqti_err
                | _ -> "An unknown database error occurred"
            in
            print_endline ("Migration execution error: " ^ error_msg);
            Lwt.return_unit
        | Ok () -> 
            print_endline "Migrations complete!"; 
            Lwt.return_unit

let () = 
    Lwt_main.run (run_migrations ());

    Dream.run ~interface:"0.0.0.0" ~port:8080
    @@ Dream.logger
    @@ Dream.router [
        Dream.get "/"
            (fun _ -> 
                Dream.html "Good morning, world!"   
            );

        Dream.get "/echo/:word"
            (fun request -> 
                Dream.html (Dream.param request "word")
            );
    ]