# Container Image for the Scoop Crawler

> This image is just for prototypical use, not for production.

The OCI image contains the crawler [scoop](https://github.com/harvard-lil/scoop).

You can run the container with:

```sh
podman run --rm -it -v ./archives:/out:z ghcr.io/deutsche-nationalbibliothek/crawler-scoop-image:main --chromium-sandbox false https://example.org/ -f warc-gzipped -o out/result.warc.gz
```

The `Containerfile` is inspired by https://github.com/harvard-lil/scoop/issues/413#issuecomment-4163956681