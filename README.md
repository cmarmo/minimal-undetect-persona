# Minimal reproducible example

- Modify `opencode.json` as necessary
- Build the image
```
docker build . -t <your image name>
```
- Launch the image
```
docker run -it --rm -p 8888:8888 <your image name>
```