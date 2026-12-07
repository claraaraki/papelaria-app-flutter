# 📚 Papelaria – App Flutter

App **Flutter** para gerenciar os produtos de uma papelaria, com banco de dados **SQLite** local (sem servidor).

Prova P2 – CMP2304 Tecnologia de Construção de Software I – Tema: **Papelaria**

Recurso principal: **produto** (`id`, `nome`, `categoria`, `preco`).

## Funcionalidades (CRUD completo)

| Ação no app                        | Operação SQL | Equivalente REST       |
|------------------------------------|--------------|------------------------|
| Abrir o app / puxar para atualizar | `SELECT`     | `GET /produto`         |
| Buscar um produto                  | `SELECT ... WHERE id = ?` | `GET /produto/:id` |
| Botão **Novo produto**             | `INSERT`     | `POST /produto`        |
| Tocar em um produto e salvar       | `UPDATE`     | `PUT /produto/:id`     |
| Ícone de lixeira (com confirmação) | `DELETE`     | `DELETE /produto/:id`  |

- Todas as consultas usam **parâmetros (`?`)** na SQL (binding)
- Erros de conexão e de execução no banco são tratados e mostrados na tela
- Validação dos campos (nome, categoria e preço ≥ 0)
- O banco é criado na primeira execução, já com alguns produtos de exemplo

## Estrutura

```
lib/
├── main.dart                          # inicialização do app
├── database/
│   ├── app_database.dart              # configuração/conexão com o banco
│   └── app_exception.dart             # erros tratados
├── models/produto.dart                # modelo (id, nome, categoria, preco)
├── repositories/produto_repository.dart  # CRUD com SQL parametrizada
└── screens/
    ├── produto_lista_screen.dart      # lista + exclusão
    └── produto_form_screen.dart       # cadastro e edição
database/script.sql                    # script de criação da tabela
```

## Como rodar

Requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

```bash
flutter create .        # gera as pastas de plataforma (android, windows...)
flutter pub get
flutter run -d windows  # ou um emulador/celular Android
```

> O SQLite funciona em **Android, iOS, Windows, Linux e macOS**.
> Não funciona no navegador (`-d chrome`).
