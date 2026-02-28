export project

```sh
find packer/example-app/debian packer/example-app/setup.sh -type f -exec sh -c '
  echo "===== $1 ====="
  cat "$1"
  echo
' _ {} \; > ./docs/example-app/project/debian.txt
```
