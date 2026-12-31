{
  services.postgresql = {
    enable = true;
    enableJIT = true;
    enableTCPIP = false;
    settings.port = 5432;
  };
}
