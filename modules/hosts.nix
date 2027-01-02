{
  config,
  lib,
  ...
}:

let
  inherit (lib)
    literalExpression
    mkOption
    types
    ;
  inherit (types)
    attrsOf
    int
    port
    raw
    str
    submodule
    ;
in
{
  options.hosts = mkOption {
    type = attrsOf (submodule {
      options = {
        domain = mkOption {
          type = str;
        };
        jobs = mkOption {
          type = int;
        };
        port = mkOption {
          type = port;
        };
        rootSshKey = mkOption {
          type = str;
        };
      };
    });
  };

  options.currentHost = mkOption {
    type = raw;
    readOnly = true;
    default = config.hosts.${config.networking.hostName};
  };

  config.hosts = {
    raspi-doboz = {
      domain = "raspi.tchfoo.com";
      jobs = 1;
      port = 42727;
      rootSshKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAf/Dv561IqbKq9mdQLdKhzDkcy0LWHV7SjHjzHXCP+4cUmryWaGTguYuLo//Qdek5WBBw2T4Xn4LVSl2aum1Jw4cJTjONqfTJieBCI/xa24QEFLPZaGDEcQWR8zD2MOmpJ5l/vYJ5nZOJ94EJ3TTtq9inv5W/yiJxcoT06kfqJrCl/J+ymQCbZVMJI+OcxE183GQPN7Ds/H7Mx0X7lRmwGYayjLFHAOHjQgRxjPsIC2U7qHg6vUKodKi5wJKCbeYdKEeC+6QVoWtejYDjRVegf2ZCfyLv1aaFT4OASyPEPgBmOaWm9e7wAvcYJuHvW3q8dIkD77IIU6rtgwmIn5Bm1wfYSQEh9AUxYgl9f/xaFiF0Zg4WMEPYOnEGIkg2Ppu0J9t0Qfi5jdJR6tSCptpFuYqF6S6M2BHFs4MggyfBpAQVItCcc0uRrJz0HupuqhpoMTad7PnGAxtNxiVZ0GthvvJ44+WJmlisPfjBDcbwd5dsO0ZaldilYeIM1Yu4Zm7mbWVZ1vqgzsWVJtTNxT42PtdPM+HlmyZqaCKsX446KeJBTX4PDEXqulW4GVfXV8uptJ2tFf+/lkOgNo2n//hiHvazd64+hpnplRXOPNKOhTKwqEmQyRIhR4QGTW+Klv4WmYLKY/tL91KUz2JCqqP5jw6e0Y5S6AxKZ5q1oZlq9MKbApn7PUPrkdQ4FqqQX0yfcuPBE9NSz8S8zwlFO5cK0s/WM0dVPjMy/205PfuzidIAs8KfPcgB1djMfzvU2Pc9zi8gLWBEriApmk2Y4AmN7qpmVt954828fXlQDuYUD9vgu8KCwGveOVn6TXSL2mB9rBcvYhUY32JUnJ4uFS2IybABRmBMglyrlD8Oqysyt4BTwu+Mof1zwelrO/aAgGeeAPphzs3x7Btfs05oP5IWrALKKPCb+aZaeIsv4brhf9CcvqyJNcTF1Ia7iqSGn55YSZhKtRXz9pF4O20E03/rp/rNsLk4ztrCNe191x5tIK9FCkdl/Uq2R5p2mGpa9JcX5et0L8k4/0knKU1sT0gQz8wI8xuEDiCADtyZ3OGWdUEVYdfA+aBSWhM4KZF+GH2/TDvthTMnZnqglboZXE0+VqhnHrIugz9oEXGV+xbWaJm0eMMxAi9c7TJGM2z9fpKNclfDJ8Ir4RMBpP3T6ddgcd3Ypq7Hjbw7H7QAwhvQ9WFszFwNWsXPwomPwBPt+0yLPWsconanEoGP/OARuk0dMNGIiL7SrVvqOfqPpnAsrg8jZ0L6wc4PJzfHZERhO646LBFne0+LV15oRJZmEYvGA/QT+HADPmqg3iOHsyKireGP++koAe5xP8SJhCNIuWu/i2ND9anbiSyinBgHtJgKnYqciegcJPeF9mro/Sk5/Qp6ZY1ojwGPb2x6Lb5U3gl9pntboEUh1Zr8HF7q9UfYVoHRTnCW+MNynWxKnPe+hW/ABsm4twUopZlw3/T3IwX/GXK9qcpYKzWA/ExXEBi/KyqKrX8RXcCjy8c34SqQzapp9uWGHz76BkGclTTtE5XIAZprma6Z6wlMv6oRzsXwnRyTfJp3aQFYym+Ka460P8Yx8iE4vo3XgOyp65Akbg03EzYcxbgPW4t1No9XDKlbMxJstj34sbCuo/uZdC97pqhixoPy5Lqx5Ft0nP9FHYTMU1d8r4AaoRqWvqP61DyY6XN7lg9f7Sp/R85wejwxatrAcyC4ZDeafDY9GsGNwyshJq7OCN9W5wNlt9VU6xf4YoMioCSBXszCQZVtSlY8BFP4tE3Xj4ZppQQRAcRc8WZW root@raspi-doboz";
    };
    raspi5-doboz = {
      domain = "raspi5.tchfoo.com";
      jobs = 4;
      port = 42728;
      rootSshKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAIJ4aQbjS7Y69aevI7HeXZG/lTPw2vwbIaggEzFPtM+bSnAaKrOu3pVh48LkrRfpWK2/JdsvceuWvAPunE0+Wd0dh2ZEJXdtfPtQuLZGg6o5vVNoJmkdmyhSxWpNfouhDF47MtNbHuAT/2asZf/pwzzNEtkQHELogvBlTcR1af3JQtCnHpHJJ1DtxCNKlqVyLgK/ZZIhNHVZKUY+HXpv35k0h1RikFmxbQzjdtA2UMvtdlevm7mFXSLH5aFQ96UHvW/F0sFHbcKIPglmlu7ZoLiCm3to2WVFgujthbMEX129LmqT6Xl3C2jRVr/qFCCR5SjqWiWMVfFP8+WVT39Hl2WGGtXiJ2CHT9K8mvtFgWoxvawfR+vegkDuxlQGLGXC5h4AlpcnUZoVD1io7PTLfUOOOpSInAGn35oRLiB44Ve6G1+E4+K+JPzOW6SUj3heZLl7GFIeFnzKzD56XN3uPouXS6N9V2OpKHt7jtL1xGH7sMYgSs3W9113BqHIqQSdo6sTfw5o9hwX3R4mS6S9KvFMLYObdUPL8HSpNaPXAZYXOXzB24vK9yfQFtVmcjUnd8Tvbxz4YLD4DUo6xY61ar3hytmSvIf1fQN9ZNAwuDnl1rM0jxsX5fE/VgWjmWpfkcJ7TupC2sgB7NOI+rW1A8K2hiviymqWHbqNajY/99n+33fw4KNODCqLhEdfD5Y8N/q11gMR/vH+ZhrIz9S9dDw0x0+Ou1GQI2NYbVpHkK6JQqtUa0ZOkwyaJoVzib0WYl5XLkI8ZEYVeKKGD2mAVDZBY5vOld/HrYHU95brcuQJZe+u9wtsXbu2x5GWlQHB+6V32r+p4XTVcW/FpkuLsjzASmzCPsyaShKDU1uQYKjyNmspR0cXx3rcN0R4wiPcbUwGgWosFHgF0TwN/N6DSDjh/G8QF7LeWt5gWU+nsI7hPwj+Yb3RGW4k6pc0Dg040RyKviSnuOanaPTFkccRHp3lcxvhoFJ+LUPbyMjHWWp0HrC414fc+ITt1YrETsmXo+wtXgacPDP3L0QCz7M+wytwPqfB4a3qmpuibGgMTW4F6CX1RJ7fe0tBwr2ASm3Pfst5BTRb43MCMDsnozeVOFqxiDfVvQyZ8+FPitj5zM8rHz5KbBwL7juqckywRXs8PMZCOeFWCkl0Fj1fo84u/uEyBl9V17Y6UE69D3BiBjjV6SRaFbdxM33Y3bQHsue9daAWWIRJ4dg4+Nc5iQqcFO1tSCX4dbvUeJHdRpAthNA+3Q51HA1iXuJ1HvaEkncKxb75uE8A9VpWKJoynbhRUM8jh22MTfwHDQjffxijNOfluhO68WbFngc/13vXgxoIIXyZV4e1tpFZZGDDCcyQ0QV4LeBfeRSB5ysBs7jNmTKG8qqaKt3SdDDv55d+WlL6i74orxvGVueh8YuEkABzgqzfJG0AOy0MnJEy2MpC1fEwGb2CChhKQudkWipqoAk7wvyZTP1SgOFPBBukR1yZWqXEflFxDWSuQ30Hi7G5JgfVoEkSDG62+JGWWvHOpJ9prWiywL+CP+lr6n1gC9Zyvoj6M0agquSXuv8USP0WHjSP1hRZmiODhMi21oWwuF/oybHE4/4I7UZQwsZoqatbG1oQfiJdWF6Ty8r7vG3QGFqhMVjjMoz742h75li4FnbsaXUV2ilxTXXfTAjQZBXIYBdOhZV7/W7Wjt9KswlyexaZpFeli+f6CqB78iSuoth6jAgMOH0SHxYteGKKwUquAt0Sk02GfyvgkDe7hmRob4KYuP8NGK2AFFIA1kilEEzQg root@raspi5-doboz";
    };
  };
}
