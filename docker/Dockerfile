# Ambiente per compilare le partiture: LilyPond 2.24, make, Python con Pillow e
# numpy, poppler (pdftoppm), ghostscript, i caratteri DejaVu, git.
# Di solito non si usa a mano: ci pensa lo script ./musica nella radice.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 LC_ALL=C.UTF-8
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      lilypond make git python3 python3-pil python3-numpy \
      poppler-utils ghostscript fonts-dejavu-core ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && git config --system --add safe.directory '*'

# la cartella del repository viene montata qui da ./musica
WORKDIR /lavoro
# la cartella personale deve essere scrivibile da qualunque utente (cache dei caratteri)
ENV HOME=/tmp
CMD ["make", "verifica"]
