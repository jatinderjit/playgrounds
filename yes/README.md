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
| C - v2   |  108MiB/s |
| C - v3   |  425MiB/s |
| C - v4   |    5MiB/s |

## System's `yes`

```sh
$ yes | pv > /dev/null
85.5GiB 0:00:15 [5.88GiB/s]
```

## Python's `print`

```sh
$ python3 -c 'while True: print("y")' | pv > /dev/null
122MiB 0:00:10 [12.3MiB/s]
```

## Python's `sys.stdout.write`

```sh
$ echo 'import sys\nwhile True:\n    sys.stdout.write("y\\n")' > yes.py
$ python3 yes.py | pv > /dev/null
340MiB 0:00:10 [34.4MiB/s]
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

Speed: 52.8MiB/s

### Version 2

Use puts instead of printf

```c
while(puts("y\n"));
```

Speed: 108MiB/s

## Version 3

Use `putchar_unlocked`

```c
while(1) {
    putchar_unlocked('y');
    putchar_unlocked('\n');
}
```

Speed: 425MiB/s

## Version 4

Using `write`

```c
#include "unistd.h"
while(write(1, "y\n", 2));
```

Speed: 5MiB/s

## Version 5

Change buffer size

```c
#define SIZE=2
char yes[128] = "y\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\ny\n";
while(write(1, yes, SIZE));
```

Speeds:

* Size 2 (same as v4): 5.4MiB/s
* Size 4: 11.7MiB/s
* Size 8: 23.6MiB/s
* Size 128: 367MiB/s
* Size 512: 1.23GiB/s
* Size 1024: 1.98GiB/s
* Size 2048: 3GiB/s
* Size 4096: 4.6GiB/s
* Size 8192: 6.07GiB/s
* Size 16384: 7.01GiB/s
