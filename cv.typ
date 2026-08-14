#set document(
  title: "CV — Михаил Савин, Lead SRE",
  author: "Михаил Савин",
)

#set page(
  paper: "a4",
  margin: (top: 15mm, bottom: 15mm, left: 18mm, right: 18mm),
  numbering: "1 / 1",
  number-align: center,
)

// ── Палитра ───────────────────────────────────────────────────────────────────
// mishka-ds 0.2, catppuccin Latte, единственный акцент — Sapphire.
// Значения зеркалят mishka-ds/tokens/tokens.json → color.light. Источник правды
// там; здесь их не подбирать на глаз и не заводить второй акцентный цвет.
//
// #209fb5 (--accent-400) намеренно не используется для текста: на плашке метрик
// он даёт 2.58:1 и не проходит даже AA large. Крупный текст и декор — accent-600
// (3.34:1 на плашке, 4.06:1 на белом).

#let fg = rgb("#4c4f69")        // --fg         Latte text
#let fg-muted = rgb("#5c5f77")  // --fg-muted   subtext1
#let accent = rgb("#0b7285")    // --accent-700 акцент-текст, AA на белом
#let accent-600 = rgb("#1c8a9d")// --accent-600 крупный текст и декор, 3:1 AA large
#let bg-elev = rgb("#e6e9ef")   // --bg-elev    mantle, подложка плашек и тегов
#let border = rgb("#ccd0da")    // --border     surface0

#set text(
  font: ("PT Serif"),
  size: 10.5pt,
  fill: fg,
  lang: "ru",
)

#show link: it => underline(
  stroke: 0.5pt + accent-600,
  offset: 2pt,
  text(fill: accent, it),
)

// ── Helpers ──────────────────────────────────────────────────────────────────

#let section(title) = {
  v(8pt)
  grid(
    columns: (auto, auto),
    gutter: 6pt,
    align: horizon,
    box(fill: accent-600, width: 3pt, height: 11pt, radius: 1.5pt),
    text(
      font: ("PT Sans"),
      size: 12pt,
      weight: "bold",
      fill: accent,
      title,
    ),
  )
  v(2pt)
  line(length: 100%, stroke: 0.5pt + border)
  v(4pt)
}

#let jobtitle(title, company, period) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    text(weight: "bold", font: ("PT Sans"), title),
    text(size: 9pt, fill: fg-muted, period),
  )
  text(size: 9pt, style: "italic", fill: fg-muted, company)
  v(2pt)
}

#let tag(t) = box(
  fill: bg-elev,
  inset: (x: 4pt, y: 2pt),
  radius: 2pt,
  text(font: ("PT Mono"), size: 8pt, fill: fg, t),
)

#let tags(items) = {
  v(2pt)
  text(size: 8.5pt, fill: fg-muted, style: "italic", "Стек: ")
  for t in items { tag(t); h(3pt) }
}

#let bullet-item(content) = {
  pad(left: 8pt, [• #content])
  v(-2pt)
}

// ── HEADER ────────────────────────────────────────────────────────────────────

#align(center)[
  #text(
    font: ("PT Sans"),
    size: 26pt,
    weight: "bold",
    "Михаил Савин",
  )
  #v(3pt)
  #text(
    font: ("PT Sans"),
    size: 13pt,
    fill: accent,
    "Head of SRE / Head of Reliability",
  )
  #v(5pt)
  #text(size: 9.5pt)[
    #link("mailto:jtprogru@gmail.com")[Email: jtprogru\@gmail.com]
    #h(6pt) · #h(6pt)
    #link("https://t.me/jtprogru")[Telegram: \@jtprogru]
    #h(6pt) · #h(6pt)
    #link("https://github.com/jtprogru")[GitHub: jtprogru]
    #h(6pt) · #h(6pt)
    #link("https://jtprog.ru")[Блог: jtprog.ru]
    #h(6pt) · #h(6pt)
    Москва, Россия
  ]
]

#v(5pt)
#line(length: 100%, stroke: 0.5pt + border)
#v(6pt)

// ── SUMMARY ───────────────────────────────────────────────────────────────────

#align(center)[
  #box(width: 97%)[
    #text(
      font: ("PT Sans"),
      size: 10pt,
    )[
      Строю надёжные системы и культуру инженерного совершенства. Более *10 лет* в инфраструктуре и более *5 лет* в SRE: _от bare-metal в HighLoad-окружениях до облачных платформ_.
      Запустил WAFaaS-платформу, строю SRE-команды с нуля, разрабатываю внутренние инструменты на Go и Python, внедряю SLI/SLO, управление инцидентами и практики IaC.
      Член программного комитета #link("https://devopsconf.io")[*DevOpsConf*]\; ментор на #link("https://getmentor.dev")[GetMentor].
    ]
  ]
]

#v(4pt)

// ── KEY METRICS ───────────────────────────────────────────────────────────────

#section("Ключевые результаты")

#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 8pt,
  box(fill: bg-elev, inset: 10pt, radius: 4pt, width: 100%)[
    #align(center)[
      #text(font: ("PT Sans"), size: 20pt, weight: "bold", fill: accent-600, "5 000+")
      #v(2pt)
      #text(size: 8.5pt, "bare-metal серверов\nпод управлением (Mail.ru/VK)")
    ]
  ],
  box(fill: bg-elev, inset: 10pt, radius: 4pt, width: 100%)[
    #align(center)[
      #text(font: ("PT Sans"), size: 20pt, weight: "bold", fill: accent-600, "~250")
      #v(2pt)
      #text(size: 8.5pt, "клиентов на WAFaaS-платформе\n(Positive Technologies)")
    ]
  ],
  box(fill: bg-elev, inset: 10pt, radius: 4pt, width: 100%)[
    #align(center)[
      #text(font: ("PT Sans"), size: 20pt, weight: "bold", fill: accent-600, "99.9%")
      #v(2pt)
      #text(size: 8.5pt, "SLA WAFaaS в production\n(Positive Technologies)")
    ]
  ],
  box(fill: bg-elev, inset: 10pt, radius: 4pt, width: 100%)[
    #align(center)[
      #text(font: ("PT Sans"), size: 20pt, weight: "bold", fill: accent-600, "240+")
      #v(2pt)
      #text(size: 8.5pt, "инженеров собрано\nв SRE-комьюнити (AvitoTech)")
    ]
  ],
)

// ── EXPERIENCE ────────────────────────────────────────────────────────────────

#section("Опыт работы")

#jobtitle([Руководитель отдела SRE — #link("https://h3llo.cloud")[h3llo.cloud]], "Облачный провайдер", "Апр 2026 — сейчас")
#bullet-item[Строю SRE-функцию с нуля: спроектировал архитектуру observability и план внедрения мониторинга.]
#bullet-item[Ввёл on-call политику и матрицу ответственности за сервисы; провёл аудит замечаний по ИБ.]
#bullet-item[Развиваю внутренний *sre-mcp* — MCP-сервер с типовыми операционными сценариями для L1/L2 Support.]
#tags(("Kubernetes", "KubeVirt", "Linstor", "Kube-OVN", "Go", "Python"))
#v(4pt)

#jobtitle([Lead Analyst SRE — #link("https://avito.tech/")[AvitoTech]], "Крупнейший классифайд России", "Май 2025 — Апр 2026")
#bullet-item[Запустил SRE-сообщество внутри компании: практики, культура, стандарты надёжности (*240+ инженеров*).]
#bullet-item[Провёл серию технологических исследований по теме Цифровых Иммунных Систем (DIS).]
#tags(("Go", "Plato", "VictoriaMetrics", "DevRel", "Community"))
#v(4pt)

#jobtitle([Tech Lead SRE (AppSec) — #link("https://ptsecurity.com/")[Positive Technologies]], "Кибербезопасность, enterprise", "Янв 2023 — Апр 2025")
#bullet-item[Запустил *WAFaaS* на платформе Yandex.Cloud с нуля за *5,5 месяцев* — от выхода в компанию до первых коммерческих клиентов; довёл платформу до *\~250 клиентов* с SLA *не ниже 99.9%*.]
#bullet-item[Собрал и возглавил SRE-команду, владеющую облачной платформой AppSec.]
#bullet-item[Внедрил *управление инцидентами и проактивный мониторинг*.]
#bullet-item[Выстроил процессы кросс-командной коммуникации между Security, Dev и Ops.]
#tags(("Terraform", "Kubernetes", "Yandex Cloud", "Go", "Python", "Prometheus"))
#v(4pt)

#jobtitle([SRE — #link("https://yabank.yandex.ru")[Яндекс.Банк]], "Финтех, экосистема Яндекс", "Мар 2022 — Ноя 2022")
#bullet-item[Управлял инфраструктурой нового банка: от staging до production Kubernetes-кластеров.]
#bullet-item[Писал микросервисы на Go и Python, решающие задачи инфраструктуры и информационной безопасности.]
#tags(("Ansible", "Terraform", "Yandex Cloud", "Python", "Go", "Kubernetes"))
#v(4pt)

#jobtitle([SRE — #link("https://vk.company/")[VK (Mail.ru Group)]], "Поиск, HighLoad", "Мар 2021 — Фев 2022")
#bullet-item[Поддержка высоконагруженных сервисов: зона ответственности *5 000+ bare-metal серверов*.]
#bullet-item[Устранил *>10 000 HIGH-ошибок* в кодовой базе SaltStack-репозитория.]
#bullet-item[Добавил автоматические проверки в CI для предотвращения регрессий инфраструктурного кода.]
#tags(("SaltStack", "Python", "Linux", "GitLab CI"))
#v(4pt)

#jobtitle(
  [Ведущий системный администратор / Руководитель отдела эксплуатации — #link("https://adv.ru")[АДВ]],
  "Digital-холдинг, e-commerce",
  "Окт 2019 — Фев 2021",
)
#bullet-item[Спроектировал и запустил инфраструктуру *SammyBeauty*: выдержала *75 000 уникальных пользователей и 225 RPS* в первый час.]
#bullet-item[Создал внутренний проект *Big-Green-Button*: шаблонный Ansible-репозиторий с one-click деплоем через GitLab CI.]
#bullet-item[Внедрил IaC (Ansible + Terraform + Proxmox), практики документирования и DocOps.]
#tags(("Ansible", "Terraform", "Proxmox", "Prometheus", "Grafana", "Zabbix", "GitLab CI"))
#v(4pt)

#jobtitle(
  "Системный администратор → DevOps-инженер / консультант",
  "Интеграторы, аутсорс, нефтегазовый сектор",
  "2014 — 2019",
)
#bullet-item[Проектировал и переносил инфраструктуры в Yandex Cloud; формировал IaC-кодовую базу.]
#bullet-item[Обучал команды практикам CI/CD, GitOps и работе с Ansible, GitLab CI.]
#bullet-item[Поддерживал инфраструктуры госсектора и e-commerce (*>2 000 серверов*).]
#bullet-item[Написал автоматизацию Zabbix→Jira: автосоздание/закрытие тикетов по триггерам (используется по сей день).]
#bullet-item[Перенёс проект с bare-metal на DigitalOcean Managed Kubernetes; оптимизировал CI/CD.]
#tags(("Zabbix", "Python", "Prometheus", "Grafana", "Kubernetes", "Ansible"))

#pagebreak()

// ── SKILLS ────────────────────────────────────────────────────────────────────

#section("Технический стек")

#grid(
  columns: (auto, 1fr),
  gutter: (6pt, 4pt),
  text(weight: "bold", size: 9.5pt, "Cloud"),
  text("Yandex Cloud, DigitalOcean, h3llo.cloud"),
  text(weight: "bold", size: 9.5pt, "Оркестрация"),
  text("Kubernetes, KubeVirt, Docker, LXC"),
  text(weight: "bold", size: 9.5pt, "IaC / Config Mgmt"),
  text("Terraform, Ansible, SaltStack"),
  text(weight: "bold", size: 9.5pt, "Виртуализация / Хранилище / Сеть"),
  text("Proxmox, VMware, Linstor, DRBD, Kube-OVN"),
  text(weight: "bold", size: 9.5pt, "Observability"),
  text("Prometheus, VictoriaMetrics, Grafana, Zabbix, OTel, Loki, Tempo"),
  text(weight: "bold", size: 9.5pt, "Данные"),
  text("PostgreSQL, Redis, Clickhouse"),
  text(weight: "bold", size: 9.5pt, "Программирование"),
  text("Go (основной), Python, Bash"),
  text(weight: "bold", size: 9.5pt, "CI/CD"),
  text("GitLab CI, GitHub Actions"),
  text(weight: "bold", size: 9.5pt, "VCS-хостинги"),
  text("GitHub, GitLab, Bitbucket"),
  text(weight: "bold", size: 9.5pt, "ОС"),
  text("Ubuntu, Debian, CentOS, RHEL"),
  text(weight: "bold", size: 9.5pt, "Практики"),
  text("SRE, IaC, GitOps, DocOps, DevOps, Agile/Scrum, Incident Management"),
  text(weight: "bold", size: 9.5pt, "Языки"),
  text("Русский (родной), Английский (Pre-Intermediate)"),
)

// ── EDUCATION ─────────────────────────────────────────────────────────────────

#section("Образование и сертификаты")

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
    *МТИ* — Разработка, сопровождение и обеспечение безопасности информационных систем \
    #text(size: 9pt, fill: fg-muted, "Не окончено, 2025-2029")
  ],
  [
    *Колледж МТИ* — Специалист по информационным системам \
    #text(size: 9pt, fill: fg-muted, "Диплом с отличием, 2022–2025")
  ],
  [
    *СГТУ им. Гагарина* — Инженер-программист \
    #text(size: 9pt, fill: fg-muted, "Не окончено, 2007–2012")
  ],
)

#v(5pt)
#text(weight: "bold", "Профессиональные сертификаты (выборка): ")
#h(4pt)
#tag("Kubernetes / Slurm-2")
#h(3pt)
#tag("Go")
#h(3pt)
#tag("Python")
#h(3pt)
#tag("Linux Administration")
#h(3pt)
#tag("IT Infrastructure Audit")
#h(3pt)
#tag("Information Security")
#h(3pt)
#tag("Digital Transformation")

// ── COMMUNITY ─────────────────────────────────────────────────────────────────

#section("Сообщество и публичность")

#grid(
  columns: (auto, 1fr),
  gutter: (6pt, 4pt),
  text(weight: "bold", size: 9.5pt, "Индустрия"),
  [Член программного комитета #link("https://devopsconf.io")[DevOpsConf]],
  // text(weight: "bold", size: 9.5pt, "Преподавание"),
  // text("РТУ МИРЭА — курсы по инфраструктуре и DevOps"),
  text(weight: "bold", size: 9.5pt, "Менторство"),
  [#link("https://getmentor.dev")[GetMentor] — помогаю инженерам расти в SRE/DevOps],
  text(weight: "bold", size: 9.5pt, "Блог"),
  [#link("https://jtprog.ru")[jtprog.ru] — технические заметки, инструкции, deep-dive статьи],
  text(weight: "bold", size: 9.5pt, "Telegram"),
  [#link("https://t.me/jtprogru")[Мишка на сервере] — hard & soft скиллы, SRE практики],
  text(weight: "bold", size: 9.5pt, "Open Source"),
  [#link("https://github.com/jtprogru")[github.com/jtprogru] — #link("https://github.com/jtprogru/srekit")[*srekit*] (Go-генератор SRE-артефактов: постмортемы, runbook'и, RFC), #link("https://github.com/jtprogru/The-Way-of-SRE")[*The-Way-of-SRE*] (подборка материалов по развитию в SRE), #link("https://github.com/jtprogru/pack-ui.nvim")[*pack-ui.nvim*] (UI для менеджера плагинов Neovim), #link("https://github.com/jtprogru/obsidian-vault-full-statistics-plugin")[*obsidian-vault-full-statistics-plugin*] (статистика хранилища Obsidian) и др.],
)


