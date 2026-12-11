FROM registry.access.redhat.com/ubi10/python-314-minimal@sha256:0f4a6743b4ca474d54df15b37aaffa760b0f856ad44cb44d97759940c8cc1c8f AS test
COPY --from=ghcr.io/astral-sh/uv:0.13.14@sha256:c27ad011934a5ce853963fef628d402706dac38f6621bf9ccdae416e8fb225e8 /uv /bin/uv

ENV \
    UV_PYTHON="/usr/bin/python3.14" \
    # disable uv cache. it doesn't make sense in a container
    UV_NO_CACHE=true

USER root
RUN microdnf install -y make
USER 1001

COPY . .
RUN make _test
