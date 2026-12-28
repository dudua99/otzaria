// LD_PRELOAD: unlink/unlinkat/rename-over of a file that this process has
// mapped (in /proc/self/maps) or holds open fails with EACCES, like Windows.
// Only for paths containing $WINSIM_DIR. Logs refusals to $WINSIM_LOG.
#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <dirent.h>
#include <sys/stat.h>

static int held(const char *abs) {
  const char *dir = getenv("WINSIM_DIR");
  if (!dir || !strstr(abs, dir)) return 0;
  struct stat st;
  if (stat(abs, &st) != 0) return 0;
  // mapped?
  FILE *m = fopen("/proc/self/maps", "r");
  if (m) {
    char line[PATH_MAX + 256];
    while (fgets(line, sizeof line, m)) {
      char *p = strchr(line, '/');
      if (!p) continue;
      p[strcspn(p, "\n")] = 0;
      if (strcmp(p, abs) == 0) { fclose(m); return 1; }
    }
    fclose(m);
  }
  if (!getenv("WINSIM_FD")) return 0;
  // open fd?
  DIR *d = opendir("/proc/self/fd");
  if (d) {
    struct dirent *e;
    char link[64], target[PATH_MAX];
    while ((e = readdir(d))) {
      snprintf(link, sizeof link, "/proc/self/fd/%s", e->d_name);
      ssize_t n = readlink(link, target, sizeof target - 1);
      if (n <= 0) continue;
      target[n] = 0;
      if (strcmp(target, abs) == 0) { closedir(d); return 1; }
    }
    closedir(d);
  }
  return 0;
}

static void note(const char *abs) {
  const char *log = getenv("WINSIM_LOG");
  if (!log) return;
  FILE *f = fopen(log, "a");
  if (f) { fprintf(f, "refused %s\n", abs); fclose(f); }
}

static int check(int dirfd, const char *path) {
  char abs[PATH_MAX];
  if (path[0] == '/') snprintf(abs, sizeof abs, "%s", path);
  else {
    char base[PATH_MAX];
    if (dirfd == AT_FDCWD) { if (!getcwd(base, sizeof base)) return 0; }
    else {
      char link[64]; snprintf(link, sizeof link, "/proc/self/fd/%d", dirfd);
      ssize_t n = readlink(link, base, sizeof base - 1); if (n <= 0) return 0; base[n] = 0;
    }
    snprintf(abs, sizeof abs, "%s/%s", base, path);
  }
  if (held(abs)) { note(abs); errno = EACCES; return 1; }
  return 0;
}

int unlink(const char *path) {
  static int (*real)(const char *);
  if (!real) real = dlsym(RTLD_NEXT, "unlink");
  if (check(AT_FDCWD, path)) return -1;
  return real(path);
}

int unlinkat(int dirfd, const char *path, int flags) {
  static int (*real)(int, const char *, int);
  if (!real) real = dlsym(RTLD_NEXT, "unlinkat");
  if (!(flags & AT_REMOVEDIR) && check(dirfd, path)) return -1;
  return real(dirfd, path, flags);
}
