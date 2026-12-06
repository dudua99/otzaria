"""Stream the immutable original Actions artifact ZIP; never forward API auth."""

import hashlib
import os
from pathlib import Path
import time
import urllib.error
import urllib.parse
import urllib.request


ARTIFACT_ID = 16008663759
EXPECTED_SIZE = 8443096434
EXPECTED_SHA256 = "79231bfcfce96a5c862bb1d77ca2ead425c07ea247f7ce5acc2ad46f5456436a"
API = f"https://api.github.com/repos/dudua99/otzaria/actions/artifacts/{ARTIFACT_ID}/zip"


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, request, response, code, message, headers, new_url):
        return None


def signed_location():
    token = os.environ["GH_TOKEN"]
    request = urllib.request.Request(API, headers={
        "Authorization": "Bearer " + token,
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": "Otzaria-verified-artifact-transfer",
    })
    opener = urllib.request.build_opener(NoRedirect())
    try:
        with opener.open(request, timeout=60):
            raise RuntimeError("Artifact API did not return its documented redirect")
    except urllib.error.HTTPError as error:
        if error.code not in (301, 302, 303, 307, 308):
            raise RuntimeError(f"Artifact API HTTP {error.code}") from None
        location = error.headers.get("Location", "")
    except urllib.error.URLError:
        raise RuntimeError("Artifact API connection failed") from None
    parsed = urllib.parse.urlsplit(location)
    if parsed.scheme != "https" or not parsed.hostname or parsed.username or parsed.password:
        raise RuntimeError("Artifact API returned an invalid HTTPS redirect")
    # GitHub's published artifact storage hosts. The token is never sent here.
    if not any(parsed.hostname.endswith(suffix) for suffix in (
            ".blob.core.windows.net", ".githubusercontent.com", ".amazonaws.com")):
        raise RuntimeError("Artifact redirect is not a recognized GitHub storage host")
    return location


def main():
    root = Path(os.environ["OTZARIA_TRANSFER_ROOT"])
    target = root / "Full-Original.outer.zip"
    partial = target.with_suffix(target.suffix + ".partial")
    if target.exists() or partial.exists():
        raise RuntimeError("Refusing to replace existing transfer input")
    for attempt in range(3):
        try:
            # This new request has no Authorization header and no cookie jar.
            request = urllib.request.Request(signed_location(), headers={
                "User-Agent": "Otzaria-verified-artifact-transfer",
            })
            hasher = hashlib.sha256()
            total = 0
            next_progress = 512 * 1024 * 1024
            with urllib.request.urlopen(request, timeout=120) as response, partial.open("xb") as output:
                while block := response.read(4 * 1024 * 1024):
                    total += len(block)
                    if total > EXPECTED_SIZE:
                        raise RuntimeError("Original artifact exceeded its pinned byte size")
                    output.write(block)
                    hasher.update(block)
                    if total >= next_progress:
                        print(f"Original artifact: {total}/{EXPECTED_SIZE} bytes", flush=True)
                        next_progress += 512 * 1024 * 1024
                output.flush()
                os.fsync(output.fileno())
            if total != EXPECTED_SIZE or hasher.hexdigest() != EXPECTED_SHA256:
                raise RuntimeError("Original artifact size or SHA256 does not match the immutable Actions receipt")
            partial.replace(target)
            print(f"Verified original artifact ZIP: {total} bytes; SHA256 {EXPECTED_SHA256}", flush=True)
            return
        except Exception:
            partial.unlink(missing_ok=True)
            # Do not expose signed redirect URLs or API credentials in diagnostics.
            if attempt == 2:
                raise RuntimeError("Original artifact transfer failed after three attempts; no input was accepted") from None
            print(f"Original artifact transfer attempt {attempt + 1} failed; retrying without accepting bytes", flush=True)
            time.sleep(10)


if __name__ == "__main__":
    main()
