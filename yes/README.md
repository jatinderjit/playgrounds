# `yes` command speed

References:

* [How is GNU `yes` so fast?](https://www.reddit.com/r/unix/comments/6gxduc/how_is_gnu_yes_so_fast/)
* [A Little Story About the `yes` Unix Command](https://endler.dev/2017/yes/) /
    [HN](https://news.ycombinator.com/item?id=32175328)

| Language | Speed     |
|----------|-----------|
| GNU      | 5.88GiB/s |
| Python   | 12.3MiB/s |
| Bash     |  733KiB/s |
| AWK      | 23.5MiB/s |
| C - v1   | 52.8MiB/s |

## System's `yes`

```sh
$ yes | pv > /dev/null
85.5GiB 0:00:15 [5.88GiB/s]
```

## Python

```python
$ python -c 'while True: print("y")' | pv > /dev/null
122MiB 0:00:10 [12.3MiB/s]
```

## Bash

```sh
$ while :; do echo 'y'; done | pv > /dev/null
7.25MiB 0:00:10 [ 733KiB/s]
```

## AWK

```sh
$ awk 'BEGIN{while(1) print "y"}' | pv > /dev/null
236MiB 0:00:10 [23.5MiB/s]
```

## C

### Version 1

```c
while(printf("y\n"));
```

```sh
./a.out | pv > /dev/null
 575MiB 0:00:11 [52.8MiB/s]
 ```
