{ pkgs, ... }:

{
  services.llama-cpp = {
    enable = true;
    # Vulkan build runs on the AMD GPU via RADV (no ROCm needed)
    package = pkgs.llama-cpp-vulkan;
    openFirewall = false;
    settings = {
      host = "127.0.0.1";
      port = 8012; # 8080 is taken by komga

      # Downloaded on first start into /var/cache/llama-cpp
      hf-repo = "unsloth/Qwen3.8-27B-GGUF:UD-IQ4_XS"; # 14.3G, fits fully in 16G VRAM
      alias = "qwen3.8-27b";
      no-mmproj = true; # skip the vision projector to save ~0.9G VRAM

      ctx-size = 32768; # opencode needs >16k; --fit offloads layers to RAM if it does not fit
      cache-type-k = "q8_0"; # halve KV cache VRAM vs f16
      cache-type-v = "q8_0";
      flash-attn = "on";
      # Unload the model (free VRAM) after 5 min without requests;
      # it reloads automatically on the next request.
      sleep-idle-seconds = 300;
      # --fit (on by default) splits layers/MoE experts between VRAM and RAM
      # automatically, so no manual n-gpu-layers / n-cpu-moe needed.

      # Qwen3 thinking-mode recommended sampling
      temp = 0.6;
      top-p = 0.95;
      top-k = 20;
      min-p = 0.0;
    };
  };

  systemd.services.llama-cpp.serviceConfig = {
    # The model download takes a while; don't let systemd give up on it
    TimeoutStartSec = "infinity";

    # The upstream module already sets DynamicUser, ProtectHome (no /home),
    # ProtectSystem=strict (read-only OS) and PrivateTmp. Also hide the data
    # disks so nothing running in this service can read them.
    # "-" = ignore if the path doesn't exist on this host.
    InaccessiblePaths = [ "-/mnt" "-/media" "-/run/media" "-/srv" ];
  };
}
