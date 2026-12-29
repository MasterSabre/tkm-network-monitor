# TKM Network Monitor

Painel de disponibilidade e latência para pequenos ambientes. A demonstração simula três serviços sem acessar a rede. Um coletor assíncrono grava amostras no SQLite e registra apenas quedas e recuperações. A API fornece o histórico e um relatório PDF.

![Painel com dados simulados](preview.png)

## Executar / Quick start

Python 3.12. Use um ambiente virtual. Run in a virtual environment.

```sh
python -m pip install -r requirements.txt
python -m uvicorn monitor:app --host 127.0.0.1
```

Abra [o painel](http://127.0.0.1:8000), [a API](http://127.0.0.1:8000/docs) ou [o PDF](http://127.0.0.1:8000/report.pdf). Para testar, execute `python -m pytest -q`. Com Docker, use `docker build -t tkm-monitor .` e `docker run --rm -p 127.0.0.1:8000:8000 tkm-monitor`. O banco do contêiner é temporário.

## Configuração

O modo simulado coleta a cada cinco segundos. A impressora alterna entre falha e recuperação. Definir HEALTH_URL ou SNMP_HOST no ambiente ativa o modo real, com pausa de 30 segundos entre ciclos. Use somente serviços autorizados. O exemplo de ambiente é uma referência e não é carregado automaticamente.

- **HTTP** usa GET e considera as respostas 2xx disponíveis. Não segue redirecionamentos.
- **SNMPv3** consulta apenas sysUpTime. Requer usuário de leitura, SHA-256 e AES-128. Configure as chaves fora do repositório.
- **Disponibilidade** é a proporção de amostras positivas nas últimas 60 por serviço. As barras mostram latência com limite visual de 54 ms. O painel exibe até 30 eventos em UTC.
- **Persistência** mantém as últimas 10.000 amostras e 500 eventos no total. Use outro MONITOR_DB ao trocar de alvo. Execute um único processo e mantenha a API local, pois não há autenticação.

## English

Local FastAPI service with SQLite history, state-change alerts and PDF export. Start with the commands above. The default simulation makes no network requests. Real monitoring is opt-in through an operator-defined HTTP endpoint or one authorized SNMPv3 device. Keep the service on loopback and run one worker. Tests cover transitions, rolling availability, PDF generation and a local HTTP endpoint. Physical SNMP devices are outside the automated test suite.
