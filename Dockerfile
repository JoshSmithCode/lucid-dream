FROM ocaml/opam:ubuntu-22.04-ocaml-5.1

# 1. Install all necessary system headers as root
USER root
RUN apt-get update && apt-get install -y \
    libgmp-dev \
    libssl-dev \
    libev-dev \
    pkg-config \
    # libmariadb-dev \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 2. Switch back to opam user to install OCaml libraries
USER opam
WORKDIR /home/opam/blog

# 3. Update opam and install the framework
RUN opam update && opam install -y \
    dream \
    dune \
    caqti \
    caqti-lwt \
    caqti-driver-postgresql \
    petrol

# 4. Set environment
ENTRYPOINT [ "opam", "exec", "--" ]
CMD [ "bash" ]