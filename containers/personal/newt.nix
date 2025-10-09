{ config, pkgs, specialArgs, ... }: let
  newtSecret = builtins.readFile config.sops.secrets.newt-secret.path;
in {
  virtualisation.oci-containers.containers = {
    newt = {
      image = "docker.io/fosrl/newt:latest";
      autoStart = true;
      environment = {
        NEWT_ID = "6wlf6ci5u9skykr";
        NEWT_SECRET = newtSecret;
        PANGOLIN_ENDPOINT = "https://pangolin.public.griha-yantra.com";
      };
    };
  };
}
