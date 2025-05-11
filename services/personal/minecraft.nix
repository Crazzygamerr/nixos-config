{
  services.minecraft-server = {
  enable = true;
  eula = true;
  declarative = true;
  serverProperties = {
    server-port = 43000;
    difficulty = 2;
    max-players = 5;
    motd = "NixOS Minecraft server!";
  };
  jvmOpts = "-Xms8G -Xmx8G -XX:+UseG1GC -XX:ParallelGCThreads=4 -XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";
};
}
