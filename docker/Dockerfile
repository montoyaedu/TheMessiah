# Ambiente per compilare le partiture: LilyPond 2.24, make, Python con Pillow e
# numpy, poppler (pdftoppm), ghostscript, i caratteri DejaVu, git.
# Di solito non si usa a mano: ci pensa lo script ./musica nella radice.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 LC_ALL=C.UTF-8

# Su alcune reti (proxy, antivirus, Docker su Mac) i pacchetti scaricati in
# chiaro arrivano alterati e apt si ferma con "Hash Sum mismatch". Queste
# impostazioni chiedono un file per volta, senza cache intermedie, e riprovano.
RUN printf '%s\n' \
      'Acquire::http::Pipeline-Depth "0";' \
      'Acquire::http::No-Cache "true";' \
      'Acquire::BrokenProxy "true";' \
      'Acquire::Retries "5";' \
      > /etc/apt/apt.conf.d/99rete-difficile

# Se uno scaricamento arriva guasto si butta e si riprova, fino a cinque volte.
RUN set -e; \
    for tentativo in 1 2 3 4 5; do \
      apt-get update \
      && apt-get install -y --no-install-recommends \
           lilypond make git python3 python3-pil python3-numpy \
           poppler-utils ghostscript fonts-dejavu-core ca-certificates \
      && break; \
      echo "scaricamento non riuscito (tentativo $tentativo): riprovo"; \
      apt-get clean; rm -rf /var/lib/apt/lists/*; sleep 5; \
      [ "$tentativo" != 5 ] || exit 1; \
    done; \
    rm -rf /var/lib/apt/lists/*; \
    git config --system --add safe.directory '*'

# la cartella del repository viene montata qui da ./musica
WORKDIR /lavoro
# la cartella personale deve essere scrivibile da qualunque utente (cache dei caratteri)
ENV HOME=/tmp
CMD ["make", "verifica"]
