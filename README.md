[![Varbase](https://raw.githubusercontent.com/Vardot/varbase/11.0.x/images/varbase-logo.png)](https://www.drupal.org/project/varbase)

<img src="logo.png" alt="Educare" width="120" />

# Educare
[![pipeline status](https://git.drupalcode.org/project/educare/badges/1.0.x/pipeline.svg)](https://git.drupalcode.org/project/educare/-/pipelines)
[![Educare](https://img.shields.io/badge/Educare-1.0.12-0d6efc?labelColor=001d38&style=flat-square)](https://git.drupalcode.org/project/educare/-/pipelines?ref=1.0.12)

An **education site template** for schools, universities, academies and e-learning platforms, built on
the [Varbase](https://www.drupal.org/project/varbase) distribution with the
[Vartheme BS5 Educare](https://www.drupal.org/project/vartheme_bs5_educare) front-end theme.

## Install on Drupal CMS

```bash
composer create-project drupal/cms PROJECT_DIR_NAME
cd PROJECT_DIR_NAME
composer require drupal/educare
```

The `1.0.x-dev` branch needs dev stability first; tagged releases do not:

```bash
composer config minimum-stability dev
composer config prefer-stable true
composer require drupal/educare:1.0.x-dev
```

Then install the site in the browser and choose **Educare** in the *Choose a site template* step,
or with Drush:

```bash
vendor/bin/drush site:install recipes/educare \
  --db-url=mysql://USER:PASSWORD@HOST/DATABASE
```

## Install on Varbase 11

To install the most recent release of Varbase 11.0.x, run this command:

```bash
composer create-project drupal/varbase_project:~11.0.0 PROJECT_DIR_NAME --no-dev --no-interaction
```

Then require the Educare site template:

```bash
composer require drupal/educare:~1.0.0
```

## Local setup with DDEV

```bash
mkdir my_educare_site
cd my_educare_site
ddev config --project-type=drupal11 --docroot=web --php-version=8.5
ddev start
ddev composer create-project "drupal/varbase_project:~11.0.0"
ddev composer require drupal/educare:~1.0.0
ddev launch
```

Finish the installation in the browser and choose **Educare** in the *Choose a site template* step.

Educare is a `type: Site` recipe: it is applied **during** the site install, by the site-template
picker — not with `drush recipe` on a site that is already installed.

## After install

Persistent Login (from Varbase Users Base) needs a session cookie lifetime of 0, or the status
report shows a *Session cookie lifetime* error. A recipe cannot set this. Copy
`web/sites/default/default.services.yml` to `web/sites/default/services.yml` if it does not exist,
and set:

```yaml
parameters:
  session.storage.options:
    cookie_lifetime: 0
```

Keep the other `session.storage.options` keys: this parameter replaces core's whole set. Then
rebuild the cache with `vendor/bin/drush cache:rebuild`.

## Add Varbase AI

Apply Varbase AI Base. Its Varbase AI Taxonomy Tagging tags Page by default. To tag News as well,
apply Taxonomy Tagging again:

```bash
ddev composer require drupal/varbase_ai_base:~1
ddev drush recipe ../recipes/varbase_ai_base
ddev drush recipe ../recipes/varbase_ai_taxonomy_tagging \
  --input=varbase_ai_taxonomy_tagging.content_type=news
```

See [Varbase AI Base](https://docs.varbase.vardot.com/developers/understanding-varbase/varbase-ai-recipes/varbase-ai-base).

## What you get

A fully configured education website — home, programs, admissions, research, student life, events,
news and contact pages — built with Drupal Canvas on the Vartheme BS5 Educare components, with
ready-made patterns that content editors can place on any page.

The template does not reinvent what Varbase already provides. It composes the base recipes and adds
only what is Educare's:

| Section | Comes from |
|---|---|
| Events — the Event content type, the events listing, related events | [Varbase Events Base](https://www.drupal.org/project/varbase_events_base) |
| News — the News content type and its listing | [Varbase News Base](https://www.drupal.org/project/varbase_news_base) |
| Search — the search index, the Content Type facet, the Date Published filter | [Varbase Search Base](https://www.drupal.org/project/varbase_search_base) |
| Pages, media, editor, workflow, SEO, forms, privacy, admin UI | the `varbase_*` and `drupal_cms_*` base recipes |
| The look of it all | [Vartheme BS5 Educare](https://www.drupal.org/project/vartheme_bs5_educare) |

Educare itself owns its theme, its pages and patterns, its demo content, and the theme repointing: the
Canvas templates that the base recipes ship against the base theme are repointed onto Vartheme BS5
Educare with the config actions from
[Varbase Recipes](https://www.drupal.org/project/varbase_recipes).

## Brand kit

Change the site's colours in Drupal Canvas, under **Brand kit**. Content editors and content
admins can edit it.

The Brand kit colours are the Bootstrap 5.3 colour variables themselves, with Bootstrap's names
(`--bs-primary`, `--bs-body-bg`, `--bs-link-color`...), set to the colours the theme renders:

- Theme colours: Primary, Secondary, Success, Info, Warning, Danger, Light, Dark.
- Page colours: Body text, Body background, Emphasis, Secondary text and background, Tertiary
  text and background, Headings, Link, Link hover, Border, Code, Highlight text and background.
- Named colours: Blue, Indigo, Purple, Pink, Red, Orange, Yellow, Green, Teal, Cyan, White, Black,
  Gray, Gray dark.

Canvas's global CSS, set by this recipe, derives the rest from them: tints, the colour
utilities, buttons, focus rings and active states. The Educare theme loads the Brand kit after
its own CSS, so a Brand kit colour wins. Keep the variable names: renaming one disconnects it.

## Requirements

- Drupal ~11.4, PHP 8.4
- Drupal CMS 2 (`drupal/cms`) or Varbase 11 (`drupal/varbase_project:~11.0.0`)

## Telemetry

Drupal CMS telemetry is off in this project's CI (`DRUPAL_CMS_TELEMETRY=0`). To keep it off on your own install, set `DRUPAL_CMS_TELEMETRY=0` in the environment before installing the site template.

## Learn more

- [Educare on Drupal.org](https://www.drupal.org/project/educare)
- [Drupal Recipes](https://www.drupal.org/docs/extending-drupal/drupal-recipes)
- [Varbase Starter](https://www.drupal.org/project/varbase_starter)

## Maintainers

Sponsored and developed by [Vardot](https://www.drupal.org/vardot).
