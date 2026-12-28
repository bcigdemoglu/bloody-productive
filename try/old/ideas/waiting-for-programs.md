# Telling a dead drive from a busy machine

Hound gives up if it finds no new program for ten seconds, because a drive whose server is gone would hold it up forever. But if Hound itself gets no processor for that long, it gives up, too, although nothing is stuck.

**A better sign than any longer limit:** a thread that waits for a dead drive sleeps, and one that only waits for its turn is ready to run (`R` in `/proc/self/task/*/stat` on Linux). So Hound could go on waiting as long as another one of its threads is `R`. Macs need something else, because they have no `/proc`.

It isn’t urgent. With 50 busy loops beside it, Hound got through 20 times out of 20. And when it gives up, nothing is lost: everything goes back, the page says why, and the next try works.
