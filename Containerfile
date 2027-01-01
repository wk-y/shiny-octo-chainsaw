FROM quay.io/fedora/fedora-bootc:45 as builder

FROM quay.io/coreos/chunkah AS chunkah
RUN --mount=from=builder,src=/,target=/chunkah,ro \
    --mount=type=bind,target=/run/src,rw \
        chunkah build --prune /sysroot/ --max-layers 128 \
          --label ostree.commit- --label ostree.final-diffid- \
          --output oci:/run/src/out

FROM oci:out
LABEL containers.bootc=1
CMD ["/sbin/init"]
