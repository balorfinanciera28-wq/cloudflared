# escape=`
FROM mcr.microsoft.com/windows/nanoserver:1809

WORKDIR C:\cloudflared
COPY cloudflared.exe C:\cloudflared\cloudflared.exe

ENTRYPOINT ["C:\\cloudflared\\cloudflared.exe"]
CMD ["--config", "C:\\config\\config.yml", "tunnel", "run"]
