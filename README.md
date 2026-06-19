# 📦 Gestão de Pedidos

Aplicativo mobile desenvolvido em **Flutter** para gestão de pedidos, produtos, estoque e relatórios financeiros de pequenos negócios.

## ✨ Funcionalidades

- **Estoque** — Cadastro e controle de ingredientes/insumos
- **Produtos** — Cadastro do cardápio com receita e custo de produção
- **Pedidos** — Criação e acompanhamento de pedidos por cliente
- **Relatório** — Análise financeira de ganhos, gastos e lucro por período
- **Notificações** — Lembretes automáticos de entrega (Android)

## 🚀 Como rodar

### Pré-requisitos
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (>=3.0.0)
- Android Studio ou VS Code

### Instalação

```bash
# Clone o repositório
git clone https://github.com/SEU_USUARIO/gestao_de_pedidos.git

# Acesse a pasta
cd gestao_de_pedidos

# Instale as dependências
flutter pub get

# Rode o app
flutter run
```

## 🛠️ Tecnologias

- **Flutter** + **Dart**
- **Provider** — Gerenciamento de estado
- **SharedPreferences** — Persistência local de dados
- **flutter_local_notifications** — Notificações agendadas
- **Google Fonts** + **FlutterFlow** theme

## 📱 Plataformas suportadas

| Plataforma | Suporte |
|---|---|
| Android | ✅ Completo |
| Windows | ✅ (sem notificações) |
| Web (Chrome) | ✅ (sem notificações) |
| iOS | ⚠️ Não testado |
