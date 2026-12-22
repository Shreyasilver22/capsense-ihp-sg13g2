# docker build -t capsense . && docker run --rm -v "$PWD":/work -w /work capsense make reproduce
FROM ubuntu:24.04
COPY tools /opt/setup
RUN CLEAN=1 /opt/setup/setup.sh /opt/capsense-tools
RUN printf '#!/bin/bash\nsource /opt/capsense-tools/env.sh\ngit config --global --add safe.directory "*"\nexec "$@"\n' > /entry.sh && chmod +x /entry.sh && apt-get install -yq make
ENTRYPOINT ["/entry.sh"]
CMD ["make", "help"]
