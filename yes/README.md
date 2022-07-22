# `yes` command speed

References:

* [How is GNU `yes` so fast?](https://www.reddit.com/r/unix/comments/6gxduc/how_is_gnu_yes_so_fast/)
* [A Little Story About the `yes` Unix Command](https://endler.dev/2017/yes/) /
    [HN](https://news.ycombinator.com/item?id=32175328)

## System's `yes`

```sh
$ yes | pv > /dev/null
85.5GiB 0:00:15 [5.88GiB/s]
```

## Python

```sh
$ python -c 'while True: print("y")' | pv > /dev/null
122MiB 0:00:10 [12.3MiB/s]
```

## Bash

```sh
$ while :; do echo 'y'; done | pv > /dev/null
7.25MiB 0:00:10 [ 733KiB/s]
```
