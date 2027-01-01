# Full test suite in a cloud container without the 27 environment failures

Verified on 01.01.2027 on dev cc6608c2c: the 16 files of the 27 known failures
(union_failures.tsv of prbody/union33-qa) gave `+777 ~5 -27` as root with the
default PATH, and `+804 ~5` (0 failed) with the steps below.

```bash
# 1. tools the release/installer tests call (CI runners have them)
apt-get install -y zstd libgtk-3-dev pkg-config
curl -sSL -o /tmp/pwsh.tgz https://github.com/PowerShell/PowerShell/releases/download/v7.5.4/powershell-7.5.4-linux-x64.tar.gz
mkdir -p /opt/pwsh && tar xzf /tmp/pwsh.tgz -C /opt/pwsh && chmod +x /opt/pwsh/pwsh && ln -sf /opt/pwsh/pwsh /usr/local/bin/pwsh

# 2. a non-root user (root ignores chmod, 18 permission tests then cannot fail the way they expect)
useradd -m tester
chmod -R a+rwX /opt/flutter <worktree>
chmod o+x /root && chmod -R a+rX /root/.pub-cache /root/.cargo /root/.rustup
mkdir -p /tmp/ttmp && chown tester /tmp/ttmp   # private TMPDIR: /tmp dirs that root created earlier are not writable for tester

# 3. clean PATH (the session puts an rm wrapper first on root's PATH; release_draft_upload_test links `command -v rm`)
su tester -c 'export PATH=/opt/flutter/bin:/root/.cargo/bin:/usr/local/bin:/usr/bin:/bin \
  PUB_CACHE=/root/.pub-cache RUSTUP_HOME=/root/.rustup CARGO_HOME=/root/.cargo TMPDIR=/tmp/ttmp; \
  cd <worktree> && flutter test -j 2 <files>'
```

Notes
- Without step 2, the 18 root-only failures are the same on every branch and on dev: compare names, not only counts.
- TMPDIR matters for the non-root run: PluginFileServer keeps uploads in a fixed folder under the system temp;
  if root created it first, every upload of the non-root run answers 500 (14 plugin_bridge_adapter tests).
