{ lib, config, ... }:
let
  quicGoogle = "${config.services.zapret2.package}/share/zapret2/files/fake/quic_initial_www_google_com.bin";
in {
  services.zapret2 = {
    enable = true;

    profiles = {
      # Discord voice/STUN (declares quic_google blob)
      "10-discord-stun" = {
        priority = 10;
        parameters = [
          "--blob=quic_google:@${quicGoogle}"
          "--filter-udp=19294-19344,50000-65535"
          "--filter-l7=discord,stun"
          "--lua-desync=fake:blob=quic_google:repeats=6"
        ];
      };

      # YouTube thumbnails
      "12-ytimg" = {
        priority = 12;
        parameters = [
          "--filter-tcp=443"
          "--filter-l7=tls"
          "--hostlist-domains=ytimg.com,ggpht.com"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tcp_ts=-1000"
        ];
      };

      # YouTube video
      "14-youtube" = {
        priority = 14;
        parameters = [
          "--filter-tcp=443"
          "--filter-l7=tls"
          "--hostlist-domains=youtube.com,googleapis.com,googlevideo.com"
          "--payload=tls_client_hello"
          "--lua-desync=multidisorder:pos=1,midsld,1220"
        ];
      };

      # HTTP
      "20-http" = {
        priority = 20;
        parameters = [
          "--filter-tcp=80"
          "--filter-l7=http"
          "--payload=http_req"
          "--lua-desync=fake:blob=fake_default_http:tcp_md5"
          "--lua-desync=multisplit:pos=method+2"
        ];
      };

      # Fallback TLS (everything not matched above)
      "30-tls" = {
        priority = 30;
        parameters = [
          "--filter-tcp=443"
          "--filter-l7=tls"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tcp_md5:tcp_seq=-10000"
          "--lua-desync=multidisorder:pos=1,midsld"
        ];
      };

      # QUIC
      "40-quic" = {
        priority = 40;
        parameters = [
          "--filter-udp=443"
          "--filter-l7=quic"
          "--payload=quic_initial"
          "--lua-desync=fake:blob=fake_default_quic:repeats=6"
        ];
      };
    };

    firewall = {
      # Physical interface only, skip Amnezia tunnel (amn0)
      interfaces = [ "wlo1" ];

      tcpPorts = [ 80 443 ];

      udpPorts =
        [ 443 ]
        ++ (lib.range 19294 19344)
        ++ (lib.range 50000 65535);

      maxPackets = 20;
    };
  };
}
