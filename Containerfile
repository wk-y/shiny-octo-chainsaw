FROM quay.io/fedora/fedora-bootc:45@sha256:cc014fc68bcd8d171eaf289df9c2739eed90b13647d27df1f902d3ae833e8420 as builder

RUN mkdir /run/src
RUN --mount=type=cache,id=fedora-bootc,target=/var/cache,sharing=locked \
    --mount=type=bind,source=scripts,target=/run/src,ro \
    /run/src/install.sh
RUN rmdir /run/src
RUN bootc container lint --no-truncate

FROM quay.io/coreos/chunkah:latest@sha256:71e593421c5de7dcc7c8c5c50e98d3bac572055a76f399f61a491d123c20a523 AS chunkah
RUN --mount=from=builder,src=/,target=/chunkah,ro \
    --mount=type=bind,target=/run/src,rw \
        chunkah build --prune /sysroot/ --max-layers 128 \
          --label ostree.commit- --label ostree.final-diffid- \
          --output oci:/run/src/out

FROM oci:out
LABEL containers.bootc=1
CMD ["/sbin/init"]
