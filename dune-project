(lang dune 3.21)

(name blog)

(generate_opam_files true)

(source
 (github username/reponame))

(authors "Author Name <author@example.com>")

(maintainers "Maintainer Name <maintainer@example.com>")

(license LICENSE)

(documentation https://url/to/documentation)

(package
 (name blog)
 (synopsis "A short synopsis")
 (description "A longer description")
 (depends
  ocaml
  dune
  dream
  petrol
  caqti
  caqti-lwt
  caqti-driver-mariadb))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
