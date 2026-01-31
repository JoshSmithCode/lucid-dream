open Petrol

(* 1. Define your starting version *)
let v0_0_0 = VersionedSchema.version [0;0;0]

(* 2. Initialize the schema *)
(* The first argument is the version, the labeled argument is the table name *)
let schema = VersionedSchema.init v0_0_0 ~name:"blog_schema"
  ~migrations:[]
