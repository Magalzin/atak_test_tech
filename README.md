## Scrapping Consumer – Teste técnico (C# + Flutter)

App full-stack que busca resultados do Google via SerpAPI (serviço terceiro, não oficial do Google).

• Back-end: .NET 9 (pasta ApiScrapping/)

Exposta em http://localhost:5021/ com GET /search.

• Front: Flutter (pasta scrapping_consumer/)

Roda em Android, iOS e Web, tanto em simuladores quanto em dispositivos reais.
Está utilizando minha API key que disponibiliza 250 requisições mensais.

---

### O que a aplicação faz:

1.  O front Flutter chama GET /search?query=...&count=... no back-end.
2.  O back-end consulta a SerpAPI e retorna uma lista de resultados orgânicos (título + link).
3.  O front exibe esses resultados.

---

### 🗂️ Estrutura do repositório

```bash
/ApiScrapping                  # .NET 9 minimal API (C#)
    /Infra
    /SerpApi
        SerpApiOptions.cs        # opções (NÃO hardcode a ApiKey aqui)
        SerpApiSearchClient.cs   # cliente SerpAPI (HttpClientFactory)
    /Services                    # serviços de aplicação
    Program.cs
    appsettings.json
    appsettings.Development.json

/scrapping\_consumer            # Flutter app (mobile + web + desktop)
    /lib
        /core
        /features
            /scrapping
                /data
                    /datasource
                        /scrapping_datasource.dart  # define a base URL conforme o alvo
                /domain
                /presentation
    /android
    /ios
    /web
```

## 🧭 Endpoints do back-end

Base: http://localhost:5021/

GET /search

• query (obrigatório): termo da busca

• count (opcional): quantidade (máx 20).

Se count <= 0, usa DefaultNum. Sempre “clampa” para [1, 20].

Exemplos:

curl "http://localhost:5021/search?query=flutter+http&count=5"

curl "http://localhost:5021/search?query=.NET+Minimal+API"

Resposta:

```json
[
  { "title": "Exemplo 1", "link": "https://..." },
  { "title": "Exemplo 2", "link": "https://..." }
]
```

# ▶️ Como rodar

## 1. Back-end (.NET)

Na pasta ApiScrapping/:

ouvir em localhost (padrão) dotnet run para permitir acesso da rede local (dispositivo real)

ASPNETCORE_URLS="http://0.0.0.0:5021" dotnet run

## 2. Front (Flutter)

Ajuste lib/scrapping_datasource.dart conforme o alvo:

```dart

const localHttpPath = 'http://127.0.0.1:5021'; // Web (mesma máquina), iOS Simulator
const androidSimulatorHttpPath = 'http://10.0.2.2:5021'; // Android Emulator (AVD)
const usbOrWifiDeviceHttpPath = 'http://<ip-da-rede>:5021'; // Dispositivo real (Android/iOS)

    •	Web (Chrome/Safari) ou iOS Simulator → use localHttpPath
    •	Android Emulator (AVD) → use androidSimulatorHttpPath (10.0.2.2 aponta pro host)
    •	Dispositivo real → use usbOrWifiDeviceHttpPath trocando <ip-da-rede> pelo IPv4 da sua máquina (mesma rede Wi-Fi)
```

Comandos:

## Android emulador

flutter run -d emulator-5554

## iOS simulador

flutter run -d "iPhone 16 Pro"

## Web

flutter run -d chrome

---

# 🌐 Check-list de rede (DEV)

Android

```android
• AndroidManifest.xml: <uses-permission android:name="android.permission.INTERNET" />
• res/xml/network_security_config.xml permitindo HTTP para 10.0.2.2, 127.0.0.1, localhost e (se precisar) o IP da LAN
• <application android:networkSecurityConfig="@xml/network_security_config">
```

iOS (simulador)

```
• Info.plist (Debug): NSAppTransportSecurity com NSAllowsArbitraryLoads = true
ou exceções por domínio (localhost/IP)
```

Web (Chrome)

```
• Ative CORS no back-end para origem do seu front em dev.
• Evite mixed content: se o front estiver em HTTPS, o back também precisa estar em HTTPS.
```

# ❗ Troubleshooting rápido

- Emulador Android não acessa localhost → use http://10.0.2.2:5021.
- Device real não conecta → máquina e device na mesma rede; back-end ouvindo em 0.0.0.0; porta liberada no firewall.
- SerpAPI responde { "error": "..." } → verifique API key e limites do plano.
- CORS na Web → configure AddCors/UseCors no .NET.

# 🔒 Observações de segurança

- A chave do SerpAPI está sendo utilzada somente com intuito de funcionar o back-end no teste técnico, para obter maior segurança utilizar variáveis de ambiente para as chaves.


