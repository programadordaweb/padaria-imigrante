# Padaria Imigrante — Site

Site institucional estático da **Padaria Imigrante** (Vera Cruz · RS), servido via **Nginx**.

> Design baseado nos princípios do [taste-skill](https://github.com/leonxlnx/taste-skill) (variante *soft*): layout intencional, tipografia decisiva (Fraunces + Inter), movimento com propósito e hierarquia de espaço — sem cair em template genérico.

---

## Estrutura

```
.
├── index.html          # Marcação semântica
├── styles.css          # Identidade visual (marrom #5C3A21 / bege #F5E6D3 / amarelo #F2C94C)
├── script.js           # Reveal no scroll, menu mobile, smooth scroll
├── nginx.conf          # Config nginx (gzip, cache, headers de segurança)
├── Dockerfile          # Imagem nginx:alpine
├── docker-compose.yml  # Orquestração local
└── .dockerignore
```

---

## Rodar com Docker (recomendado)

```bash
docker compose up -d --build
```

Abra: **http://localhost:8080**

Para parar:

```bash
docker compose down
```

## Rodar só com Docker (sem compose)

```bash
docker build -t padaria-imigrante .
docker run -d -p 8080:80 --name padaria padaria-imigrante
```

## Rodar com Nginx local (sem Docker)

1. Copie os arquivos `index.html`, `styles.css`, `script.js` para o diretório web do nginx (ex.: `/usr/share/nginx/html/` no Linux ou `C:\nginx\html\` no Windows).
2. Substitua o `nginx.conf` pelo deste repositório.
3. Recarregue: `nginx -s reload`

## Preview rápido (sem nginx)

Abra `index.html` direto no navegador, ou rode um servidor estático qualquer:

```bash
python -m http.server 8080
```

---

## Identidade visual

| Token             | Cor      | Uso                                          |
|-------------------|----------|----------------------------------------------|
| `--c-brown`       | #5C3A21  | Cor principal (pão/forno) — botões, headers  |
| `--c-brown-deep`  | #3E2614  | Texto sobre claro, footer                    |
| `--c-cream`       | #F5E6D3  | Bege confortável                             |
| `--c-cream-soft`  | #FBF4E8  | Fundo geral                                  |
| `--c-yellow`      | #F2C94C  | Destaque (CTA, badges)                       |
| `--c-text`        | #2A2118  | Texto principal                              |

**Tipografia:** Fraunces (serifa, títulos) + Inter (sans, corpo).

---

## Conteúdo de negócio

- **Endereço:** Rua Tiradentes, 1411 — Centro, Vera Cruz/RS
- **WhatsApp:** (51) 98039-2327
- **Avaliação Google:** 4,7 estrelas (200+ avaliações)
- **Serviços:** Padaria, Restaurante (buffet a quilo), Lanchonete

---

## Deploy

Para produção em um servidor com Nginx nativo, basta copiar os 3 arquivos do site para o `root` configurado e usar o `nginx.conf` como base. Os headers de segurança, gzip e regras de cache já vêm prontos.

Para deploy via container, qualquer plataforma que rode imagens Docker funciona (Fly.io, Railway, Render, Coolify, VPS com docker compose, etc.).
