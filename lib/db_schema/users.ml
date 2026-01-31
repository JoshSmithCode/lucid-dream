open Petrol
open Petrol.Postgres (* Still fine for MariaDB types *)

(* The table definition should look like this *)
let table, Expr.[id; name; email; password] =
  VersionedSchema.declare_table Db.schema
    ~name:"users"
    Schema.[
      field "id" ~ty:Type.int ~constraints:[primary_key ~auto_increment:true ()];
      field "name" ~ty:Type.text ~constraints:[not_null ()];
      field "email" ~ty:Type.text ~constraints:[not_null (); unique ()];
      field "password" ~ty:Type.text ~constraints:[not_null ()];
    ]