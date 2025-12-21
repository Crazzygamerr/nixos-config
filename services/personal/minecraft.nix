{ pkgs, ... }: {
  services.minecraft-server = {
		package = pkgs.unstable.minecraft-server;
		enable = true;
		eula = true;
		declarative = true;
		serverProperties = {
			server-port = 43000;
			difficulty = 2;
			max-players = 6;
			motd = "NixOS Minecraft server!";
			level-name = "new_world2";
		};
		jvmOpts = "-Xms8G -Xmx8G -XX:+UseG1GC -Djava.net.preferIPv4Stack=true -XX:ParallelGCThreads=4 -XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";
};
}
