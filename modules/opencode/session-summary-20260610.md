# NixOS Config Session Summary — 2026-06-10

## Goal
Set up ollama with CUDA GPU acceleration (GTX 1070 Ti) on the `ollama` NixOS host, configure passwordless `nixos-rebuild test`, and switch opencode to use the local model.

## Host
- Hostname: `nixos` (ollama host)
- GPU: NVIDIA GeForce GTX 1070 Ti (PCI ID `10DE:1B82`)
- Driver: NVIDIA 580.159.04 (Legacy branch, required for Pascal GPUs)
- CUDA Version: 13.0

## Files Changed

### `modules/terminal/utils/ollama.nix`
Custom derivation for ollama CUDA binary (pre-built from GitHub releases, v0.30.5).
- Fetches `ollama-linux-amd64.tar.zst` from GitHub releases
- Uses `autoPatchelfHook` for dependency resolution
- `buildInputs`: `stdenv.cc.cc.lib`, `zlib`, `openssl`, `vulkan-loader`
- `runtimeDependencies`: `linuxPackages.nvidiaPackages.legacy_580` (adds RPATH for `libcuda.so.1` at runtime), `vulkan-loader`
- `autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" ]` — `libcuda.so.1` is only available at runtime via `/run/opengl-driver/lib/`
- Installs the binary to `$out/bin/ollama` and bundled libs to `$out/lib/ollama/`
- The bundle includes `cuda_v12/`, `cuda_v13/`, `vulkan/` subdirectories with `libggml-cuda.so` and `llama-server` binary

### `hosts/ollama/drivers.nix`
- Uses `nvidiaPackages.legacy_580` instead of `production` (GTX 1070 Ti requires legacy driver 580.x)

### `hosts/ollama/configuration.nix`
- Imports: `hardware-configuration.nix`, `drivers.nix`, `../../modules/opencode/opencode.nix`, `../../modules/terminal/utils/ollama.nix`
- Added `security.sudo.extraRules` for passwordless `nixos-rebuild test`:
  ```nix
  security.sudo.extraRules = [{
    groups = [ "wheel" ];
    commands = [{
      command = "/run/current-system/sw/bin/nixos-rebuild test*";
      options = [ "NOPASSWD" ];
    }];
  }];
  ```
  - Only `test*` subcommand (no `switch`, `boot`, `build` without password)
  - Uses absolute PATH-resolved path (not the nix store path) so sudo matches what the shell invokes

### `modules/opencode/opencode.nix`
- Created as a package-only module for opencode
- Moved from `modules/terminal/utils/opencode.nix` to dedicated `modules/opencode/` directory

### `modules/opencode/session-summary-20260610.md`
- This file — full session summary for feeding to qwen as baseline context

### Removed
- `hosts/ollama/aider.nix` — deleted
- `modules/ai/` — entire directory deleted
- `modules/services/ollama.nix` — deleted
- `modules/services/opencode.nix` — deleted
- `hosts/wsl/configuration.nix` — cleaned stale AI module imports

### `~/.config/opencode/opencode.jsonc`
Set `model: "ollama/qwen3:8b"` to switch from cloud to local inference.

## Key Technical Details

### CUDA Library Resolution
- `libcuda.so.1` lives at `/run/opengl-driver/lib/` (symlink to nvidia-x11-580.159.04)
- Not available at build time in the Nix sandbox
- `autoPatchelfIgnoreMissingDeps` allows the build to succeed despite missing `libcuda.so.1`
- `runtimeDependencies` adds `${legacy_580}/lib` to RPATH so the bundled `libggml-cuda.so` finds it at runtime

### GPU Performance
- Model: `qwen3:8b` (8B parameters)
- VRAM: 8192 MiB (GTX 1070 Ti)
- Only 9/37 layers offloaded to GPU (model too large to fully fit in 8GB)
- Remaining 28 layers run on CPU
- Partial offloading — correct responses but slower generation

### Passwordless sudo
- `sudo -n` NOPASSWD only works for `nixos-rebuild test*` via the wrapper path `/run/current-system/sw/bin/nixos-rebuild`
- `nixos-rebuild switch` and `boot` still require a password

### Why Pre-built Binary Instead of nixpkgs `ollama-cuda`
- Source build via `pkgs.ollama-cuda` fails — CUDA compiler tools (`ptxas`, `fatbinary`, `cicc`) segfault during build

## Git Commits (chronological)
```
fba6210 fix: patch interpreter on all binaries in ollama bundle
621923b fix: set interpreter for ollama binary
379c9ff fix: manual RPATH for ollama CUDA binary
bc36980 fix: ignore libcuda.so.1 at build time, use runtimeDependencies instead
4a4e673 fix: use glob path for nixos-rebuild sudo rule (failed — * not allowed in sudoers)
1d830c1 fix: use absolute path for nixos-rebuild sudo rule
fcd8f83 refactor: move opencode to dedicated module dir
```

## Build Commands
```bash
# Test (no password needed after rule activated):
sudo -n nixos-rebuild test --flake /home/star/.nixos-config#ollama

# Switch (requires password):
sudo nixos-rebuild switch --flake /home/star/.nixos-config#ollama
```

## Verify GPU Usage
```bash
ollama serve &
curl -s http://localhost:11434/api/chat \
  -d '{"model":"qwen3:8b","messages":[{"role":"user","content":"hi"}],"stream":false}'
nvidia-smi
```
Look for `llama-server` process under "Processes" in `nvidia-smi` output.

## Relevant Store Paths
- Current ollama binary: `/nix/store/4ws14cmgf3sxnk9hxl4mfr86s4x7gyzn-ollama-cuda-bin/bin/ollama`
- Current system: `/nix/store/8vdxww15kf7mnl2k9l4x66llw5yr13f4-nixos-system-nixos-26.11.20260608.8c3cede`
