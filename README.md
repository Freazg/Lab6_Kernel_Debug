# Lab6: Kernel Module Debugging

**Student:** Sas Yevhenii, IO-31

## Description

Demonstrates kernel debugging techniques:
- BUG_ON() instead of return -EINVAL
- Forced kmalloc failure
- Crash analysis with addr2line
- Module section addresses via sysfs

## Key Changes

1. Line 46: BUG_ON(count > 10)
2. Lines 48-54: Forced entry = NULL for 5th element
3. Line 64: NULL pointer dereference
4. Makefile: Added -g -DDEBUG

## Build
```
make
```

## Crash #1: BUG_ON (count=15)
```
kernel BUG at hello.c:46!
PC: bf00504c = hello_init+0x4c
Decoded: hello.c:46 (BUG_ON line)
```

## Crash #2: NULL Pointer (count=7)
```
Forcing kmalloc failure for element 5
Unhandled fault at 0x00000008
PC: bf0050c8 = hello_init+0xc8
Decoded: hello.c:64 (entry->timestamp)
```

## Module Addresses
```
.init.text = 0xbf005000
.rodata    = 0xbf001078
.data      = 0xbf002000
__bug_table = 0xbf00200c
```

## Analysis

| Crash | Address | Offset | Line | Cause |
|-------|---------|--------|------|-------|
| #1 | bf00504c | 0x4c | 46 | BUG_ON |
| #2 | bf0050c8 | 0xc8 | 64 | NULL+8 |

## Author

Sas Yevhenii, IO-31
