# Changelog

All notable changes to the Educare site template recipe are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.21] - 2027-01-02
### Added
- Add structured data for programs. A Site Admin may edit the brand kit
  ([#3639454](https://git.drupalcode.org/project/educare/-/work_items/3639454)).

### Fixed
- Three related stories below every article and two related events below every event
  ([#3639450](https://git.drupalcode.org/project/educare/-/work_items/3639450)).
- Add descriptions and pictures for sharing to the main pages, and fix the banners of seven news posts and
  the text of a demo page
  ([#3639451](https://git.drupalcode.org/project/educare/-/work_items/3639451)).
- Add the time to events, and the main pages and the texts of news posts to the search
  ([#3639452](https://git.drupalcode.org/project/educare/-/work_items/3639452)).
- Demo events stay public now that events follow the editorial workflow
  ([#3639453](https://git.drupalcode.org/project/educare/-/work_items/3639453)).
- Fix the preview link of a draft program. For new sites. On an existing site, give Anonymous and
  Authenticated the permission "Access unpublished" for this content
  ([#3639456](https://git.drupalcode.org/project/educare/-/work_items/3639456)).

### Changed
- Require the newest releases of the Varbase recipes and the theme.

## [1.0.20] - 2027-01-01
### Fixed
- Follow the approved design on all pages, in the header, the footer and the brand kit. Existing sites keep
  their pages
  ([#3639448](https://git.drupalcode.org/project/educare/-/work_items/3639448)).
- Texts are 16 px, before 18 px. Headings are written as typed, without forced title case
  ([#3639269](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639269)).
- Accessibility: a clear focus ring on links and buttons, a hero slider that waits for the visitor, and
  names for menus and links
  ([#3639265](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639265)).
- Screen readers skip the decorative quotation marks
  ([#3639447](https://git.drupalcode.org/project/educare/-/work_items/3639447)).

### Changed
- Require Vartheme BS5 Educare 1.0.20.

## [1.0.19] - 2026-12-30
### Added
- Support languages that are written from right to left, such as Arabic and Hebrew, in every component
  ([#3639258](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639258)).
- List the programs and the search results in the language of the page
  ([#3639443](https://git.drupalcode.org/project/educare/-/work_items/3639443)).
- Build tabs in Drupal Canvas, with the new components Tab Item and Tab Pane
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639259)).
- CTA: set the size of the button, and open its link in a new tab
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639259)).

### Fixed
- Show the errors of a form at its fields only, and every message below the header. Before, a large list of
  all errors stood above the header
  ([#3639263](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639263)).
- Give a valid and an invalid form field the light border of the design
  ([#3639446](https://git.drupalcode.org/project/educare/-/work_items/3639446)).
- Finish the installation when another language than English is chosen in the installer. Before, it stopped
  while the pages were created
  ([#3639444](https://git.drupalcode.org/project/educare/-/work_items/3639444)).
- Follow the components of Vartheme BS5 Educare, so a new site has one version of each component
  ([#3639443](https://git.drupalcode.org/project/educare/-/work_items/3639443)).
- CTA: the text and the address of the button are empty by default. They were "bg-none"
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639259)).
- Field Tags: print the label as its heading, and put the utility classes on the wrapper
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639259)).
- Show the events in one column on tablets, so that long titles have room
  ([#3639444](https://git.drupalcode.org/project/educare/-/work_items/3639444)).
- Show the icons on the password page. On a development site, the page stopped with an error
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639259)).
- Card Hero: print the content of the slots "Actions" and "Card media". Before, a component that was dropped
  into them did not show
  ([#3639262](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639262)).

### Changed
- Require Vartheme BS5 Educare 1.0.19.

## [1.0.18] - 2026-12-29
### Fixed
- Give every button and menu link an address that opens the right page
  ([#3639442](https://git.drupalcode.org/project/educare/-/work_items/3639442)).
- Write the slides, the cards and the answers of the FAQ for the university. Before, some described a Drupal
  site, and all questions had one answer
  ([#3639442](https://git.drupalcode.org/project/educare/-/work_items/3639442)).
- Give every news post its own date. Before, the pages of the listing repeated some posts and left out
  others
  ([#3639442](https://git.drupalcode.org/project/educare/-/work_items/3639442)).
- List events as cards on the tag pages, and show their date in the search results
  ([#3639442](https://git.drupalcode.org/project/educare/-/work_items/3639442)).
- Keep one order in the search results. Before, some results showed twice, and others never
  ([#3639442](https://git.drupalcode.org/project/educare/-/work_items/3639442)).
- Show the title of every page: error pages, web forms, tag pages, listings and profiles had none
  ([#3622825](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3622825)).
- Repair display faults on phones: the text on hero slides, featured and overlay cards, the checkboxes of
  web forms, and the side spacing of sections
  ([#3639255](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639255)).
- A listing with the short pager and more than one page, for example a tag with more than ten items, no
  longer answers with an error 500
  ([#3639255](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639255)).
- A change to the header, the footer or another layout can be published right after the installation.
  Before, it was refused until the caches had been rebuilt
  ([#3639613](https://git.drupalcode.org/project/varbase_components/-/work_items/3639613)).
- Empty the caches at the very end of an installation. Before, a visit in its last seconds could leave the
  new site with the layouts of that moment until the caches were rebuilt
  ([#3638959](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638959)).
- The status report of a new site no longer calls its layouts invalid when cron ran during the installation
  ([#3638962](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638962)).
- The search of a new site finds the text of lists also when cron ran during the installation
  ([#3638963](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638963)).
- Give the search index and the cron an empty session after a response. Publishing a page with a listing or
  a form no longer logs errors, and the search index gets the whole text of the page
  ([#3638961](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638961)).
- Give new sites the fallback text format of Drupal. Before, a text that was saved without a format was not
  printed, and the log got an alert
  ([#3629533](https://git.drupalcode.org/project/varbase_editor_base/-/work_items/3629533)).
- Load an image as soon as its edge shows, like the next card of a slider. Before, the edge stayed empty
  ([#3639155](https://git.drupalcode.org/project/drimage_improved/-/work_items/3639155)).
- Show an image with a fixed aspect ratio, like in a list of podcast episodes, on a development site.
  Before, an error stood in its place
  ([#3639157](https://git.drupalcode.org/project/drimage_improved/-/work_items/3639157)).
- Call the link to the Drupal CMS documentation "Documentation". Before, the administration menu had two
  entries called "Help"
  ([#3634043](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634043)).
- Show the text of a hero slide in full on phones, and let the image fill the slide. The button was cut off
  on a small screen
  ([#3639254](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639254)).
- Leave the icon out of the names of the social links. A screen reader read the icon out as part of the name
  ([#3639253](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639253)).
### Changed
- Require Varbase Admin Base 1.0.11, Varbase Content Base 1.0.10, Varbase Editor Base 1.0.4, Varbase Demo
  Content 1.0.2 and Vartheme BS5 Educare 1.0.18.

## [1.0.17] - 2026-12-28
### Fixed
- A visit during the installation no longer leaves the new site on an HTTP 500 until the caches are rebuilt:
  Varbase Recipes 1.0.4 clears the caches at the end
  ([#3638954](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638954)).
- A new site on Drupal CMS no longer shows errors in the status report: supported ImageMagick, Sophron and
  CKEditor Media Resize releases, and the session cookie lifetime that Persistent Login needs
  ([#3636078](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636078), [#3634041](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634041)).
- Images show on a server without ImageMagick ([#3636075](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636075)).
- The reason of a form error shows under the field again ([#3639250](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639250)).
### Changed
- Remove the manual session cookie step from the README ([#3639439](https://git.drupalcode.org/project/educare/-/work_items/3639439)).
- Require Varbase Admin Base 1.0.10, Varbase Performance Base 1.0.3 and Vartheme BS5 Educare 1.0.15.
- The media tests use a valid image and wait for the uploaded file, and the two image scenarios run again ([#3639441](https://git.drupalcode.org/project/educare/-/work_items/3639441)).

## [1.0.16] - 2026-12-13
### Fixed
- Install fails with the next Drupal CMS release, which moves to Editoria11y 3: drop the Canvas
  components for Editoria11y 2's dashboard views, make their config actions optional, and hide
  Editoria11y 3's dashboard blocks from the Canvas library the same way
  ([#3639434](https://git.drupalcode.org/project/educare/-/work_items/3639434)).
- Require Vartheme BS5 Educare 1.0.14, which loads jQuery before the Better Exposed Filters
  auto-submit script on Drupal 11.5
  ([#3639245](https://git.drupalcode.org/project/vartheme_bs5_educare/-/work_items/3639245)).
### Changed
- Pin the Varbase recipes and the theme to their latest releases.
- Document installing on Drupal CMS and the Persistent Login session setting
  ([#3639436](https://git.drupalcode.org/project/educare/-/work_items/3639436)).
- CI keeps the recipe under test in the Drupal CMS test site lock file
  ([#3639435](https://git.drupalcode.org/project/educare/-/work_items/3639435)).

## [1.0.15] - 2026-11-26
### Fixed
- Install fails on Drupal 11.5: the Navigation Shortcuts Canvas component needs the removed navigation_shortcuts block ([#3639432](https://git.drupalcode.org/project/educare/-/work_items/3639432)).

## [1.0.14] - 2026-11-25
### Changed
- Use caret constraints with ^11.4 || ^12.0 to allow Drupal 11.5 and Drupal 12 in Educare
  ([#3639430](https://git.drupalcode.org/project/educare/-/work_items/3639430)).
- Update the DDEV PHP version to 8.5 in the README
  ([#3639428](https://git.drupalcode.org/project/educare/-/work_items/3639428)).

## [1.0.12] - 2026-11-22
### Added
- A Drupal Canvas brand kit that restyles the whole site: the Bootstrap 5.3 colour variables
  as the default palette, global CSS that derives tints, utilities and buttons from them, and
  the "Administer brand kit" permission for content editors and content admins.
  [#3638670](https://www.drupal.org/i/3638670)
### Fixed
- Move the Privacy policy page from `/privacy` to `/privacy-policy`, where the contact form
  consent link points, repoint the footer link and the cookie consent privacy link, and add a
  draft-for-demo warning that tells editors to replace it with the site's own privacy statement
  before launch.
  [#3639417](https://www.drupal.org/i/3639417)
- Fresh installs no longer report invalid items under Canvas data health. Each component in the
  shipped patterns has a label (Canvas 1.13 rejects `label: null`), and the recipe no longer ships
  the Navbar Component config, which Canvas disables (the theme's Navbar has an empty value in its
  Placement options) and so could never bring up to date.
  [#3639418](https://git.drupalcode.org/project/educare/-/work_items/3639418)
- Ship a published Terms and Conditions page at `/terms-and-conditions`, where the Contact Us
  consent link points, with a footer link and the same draft-for-demo warning as the Privacy
  policy. The link opened "Page not found".
  [#3639421](https://git.drupalcode.org/project/educare/-/work_items/3639421)
- Site admins and SEO admins can add, edit and delete programs, as they can events, news and
  utility pages. They got "Access denied".
  [#3639422](https://git.drupalcode.org/project/educare/-/work_items/3639422)
- Stop shipping the Card Hero Component config, made before the theme added the Border radius
  prop. Canvas disables it (the theme's Card Hero has `#` as its button URL example, which
  Canvas refuses) and so could never bring it up to date. Nothing in the recipe uses it.
  [#3639424](https://git.drupalcode.org/project/educare/-/work_items/3639424)
- Create the header search block after the search view display that provides it, so the install
  no longer warns three times that the `views_exposed_filter_block:search-block_1` block plugin
  was not found. The header region now pins the site branding and main menu block versions, and
  the recipe keeps the English site branding version on non-English installs, as Varbase Starter
  does since 1.0.0-rc2.
  [#3639423](https://git.drupalcode.org/project/educare/-/work_items/3639423)
- Require the News category, the Event date and the Program type and study level, which the
  Canvas templates bind. A News post, Event or Program saved without them broke its page with a
  rendering error and an Event without a date was missing from the event listings.
  [#3639425](https://git.drupalcode.org/project/educare/-/work_items/3639425)
- Fit the All programs button in the Contact Us side card, whose label was clipped and overlapped
  by its icon at tablet widths.
  [#3639426](https://git.drupalcode.org/project/educare/-/work_items/3639426)

### Changed
- The README requires the released Educare (`~1.0.0`) on a released Varbase 11.0.x.
  [#3639420](https://git.drupalcode.org/project/educare/-/work_items/3639420)

## [1.0.11] - 2026-11-14
### Fixed
- Installing in a language other than English no longer stops with "is not a version that exists
  on component config entity": the recipe keeps the English version of each block component it
  pins, beside the one Canvas made in the install language.
  [#3638219](https://www.drupal.org/i/3638219)

## [1.0.10] - 2026-11-13
### Fixed
- Find the home page when the site's default language is not English.
  [#3636516](https://www.drupal.org/i/3636516)
- Confirm the contact form inline, in place of the form, so submitting it on its Canvas page no
  longer shows an error. [#3636516](https://www.drupal.org/i/3636516)
- Use the Educare Theme - Bootstrap 5 PNG email logo (`logo-email.png`) in HTML emails instead of
  the SVG site logo, which many email clients do not show. Needs Vartheme BS5 Educare 1.0.7 or
  later. [#3637903](https://www.drupal.org/i/3637903)
- Move the expired demo events forward so the Events listing pages again.
  [#3636284](https://www.drupal.org/i/3636284)
- Replace text copied from real universities and a news report, placeholders and typos in the
  demo content. [#3636085](https://www.drupal.org/i/3636085)

### Changed
- Require Node.js 24 or later for the test tooling, and run the CI Node jobs on `node:24`.
  [#3635692](https://www.drupal.org/i/3635692)

## [1.0.9] - 2026-11-01
### Changed
- Require Drupal CMS Search 2.2.7 or later. Its search view no longer has a page display, so the
  recipe stops disabling it; the Canvas page still owns `/search`.
  [#3633829](https://www.drupal.org/i/3633829)
- Turn Drupal CMS telemetry off in CI (`DRUPAL_CMS_TELEMETRY=0`), and document how to keep it off
  on your own install. [#3633829](https://www.drupal.org/i/3633829)
- Document how to add Varbase AI without a Blog content type. Varbase AI Taxonomy Tagging now tags
  Page, so Varbase AI Base needs no input. [#3633119](https://www.drupal.org/i/3633119)

## [1.0.8] - 2026-10-19
### Added
- Search on Varbase Search Base: a Canvas search page at `/search` with a filter rail for
  Category, Content type and Date Published, and result cards with image, summary and date.
  [#3631205](https://www.drupal.org/i/3631205)
- A Copy link item in the Social media menu, shipped disabled because the design does not show it
  in the footer. Enable it to copy the page address, through the HTMX handler in Vartheme BS5 Educare
  ([#3631093](https://www.drupal.org/i/3631093)). [#3631094](https://www.drupal.org/i/3631094)

### Changed
- The search view's page display is disabled; the Canvas page owns `/search`, and the header search
  still submits `keywords` to it. [#3631205](https://www.drupal.org/i/3631205)

## [1.0.7] - 2026-10-11
### Changed
- Remove the temporary CI-only `enshrined/svg-sanitize` alias. `drupal/svg_image`
  3.2.5 allows svg-sanitize 1.0, so installs no longer need the alias.
  [#3629799](https://www.drupal.org/i/3629799)

## [1.0.6] - 2026-10-09
### Fixed
- Stop requiring the `drupal_cms_admin_ui`, `drupal_cms_media` and
  `drupal_cms_privacy_basic` recipes, which Drupal CMS 2.2 removed, so Educare
  installs on Drupal CMS 2.2.3 and later. Editors now land on the Varbase welcome
  dashboard from Varbase Admin Base. [#3629382](https://www.drupal.org/i/3629382)

### Changed
- Cover the Varbase welcome dashboard in the functional testing suite, and check
  the removed events "Industry" filter on the filter form only.

## [1.0.5] - 2026-09-27
### Changed
- Updated `@vardot/varbase-e2e` to 2.0.7 and gated the full AA accessibility
  audit. [#3625578](https://www.drupal.org/i/3625578)
- The events filters and paging test no longer asserts a fixed card count on the
  last events page.

## [1.0.4] - 2026-09-23
### Fixed
- Views and taxonomy pages rendered with no `h1`, because Canvas leaves the page
  title out of those pages. [#3625285](https://www.drupal.org/i/3625285)
- Contact region label was a bolded paragraph instead of a heading, so the
  section had no heading in the outline.
  [#3625240](https://www.drupal.org/i/3625240)
- Share block sat at the top of the event title row instead of the bottom.
  [#3625305](https://www.drupal.org/i/3625305)

### Changed
- Re-exported the Canvas component configs after the card heading-level props.
  [#3625238](https://www.drupal.org/i/3625238)
- Updated `@vardot/varbase-e2e` to 2.0.6 and made the step timeout actually take
  effect. [#3625377](https://www.drupal.org/i/3625377)

## [1.0.3] - 2026-09-14
### Added
- Newsletter Canvas page at `/newsletter`, built from the template's own
  components and refined to the Educare design.
  [#3622820](https://www.drupal.org/i/3622820)

### Fixed
- Footer SUBSCRIBE button linked to the contact page instead of the newsletter
  form. [#3622820](https://www.drupal.org/i/3622820)

### Changed
- Require `drupal/varbase_webform_base:~1.0.2`, which carries the email field
  height fixes the Newsletter page depends on.

## [1.0.2] - 2026-09-10
### Changed
- Added a Drupal CMS build-and-install CI job and switched functional testing to Drupal CMS only. [#3622091](https://www.drupal.org/i/3622091)
- Pinned every base recipe and the Educare theme to their released versions instead of dev branches.

### Fixes
- Install `canvas_page_template_component` from the recipe, so `drush site:install` on a Drupal CMS host no longer aborts with a synthetic service ("kernel") error. [#3622106](https://www.drupal.org/i/3622106)
- Removed the 21 Canvas component configs for noUi Vartheme BS5 Educare components shipped in a broken fallback state. [#3622085](https://www.drupal.org/i/3622085)

## [1.0.1] - 2026-09-08
### Changed
- Pinned every base recipe and the Educare theme to their released versions instead of dev branches.

### Fixes
- Removed the four never-applied base recipes, so the template resolves on Stable for Drupal CMS. [#3621335](https://www.drupal.org/i/3621335)
- Took the refused, allowed and page-title steps from the Varbase functional testing suite. [#3621385](https://www.drupal.org/i/3621385)

## [1.0.0] - 2026-09-06
### Changed
- First stable release. The recipe is unchanged from 1.0.0-rc1; every `drupal/varbase_*` and `drupal/vartheme_bs5_educare` dependency now resolves to a stable 1.0.0 release, so `composer require drupal/educare:~1` installs on a stock Drupal CMS project template at its default `minimum-stability: stable`.
- Named the colour contrast and top-level heading accessibility rules in the home page regression scenarios. [#3621202](https://www.drupal.org/i/3621202)

## [1.0.0-rc1] - 2026-09-06
### Changed
- Release candidate. No functional changes since 1.0.0-beta1; the dependencies are pinned to releases instead of `1.0.x-dev`.

## [1.0.0-beta1] - 2026-09-05
### Changed
- Gave the site template a properly framed installer screenshot and a description in the Drupal CMS house style. [#3620996](https://www.drupal.org/i/3620996)

## [1.0.0-alpha3] - 2026-09-05
### Changed
- Re-exported the Canvas component configs for the Canvas Icon Picker. [#3620058](https://www.drupal.org/i/3620058)
- Moved Search after Varbase Content Base in `recipe.yml`. [#3620242](https://www.drupal.org/i/3620242)
- Pinned the block component versions to `active`, so a stale hash cannot 500 the Canvas pages. [#3620438](https://www.drupal.org/i/3620438)

### Removed
- The Varbase Patches requirement and the Drupal CMS wiring script from the recipe. [#3618244](https://www.drupal.org/i/3618244)
- `drupal/varbase_dev_base` from `composer.json`: a development recipe that was required but never applied. [#3620331](https://www.drupal.org/i/3620331)
- The dead `drupal-libraries-sync.js` script. [#3620349](https://www.drupal.org/i/3620349)

## [1.0.0-alpha2] - 2026-08-17
### Added
- Header search box, a heading on the search results page, and one result per row. [#3617501](https://www.drupal.org/i/3617501)
- Varbase Patches in the Composer requirements. [#3614680](https://www.drupal.org/i/3614680)

### Changed
- Moved the Stories view displays to Varbase News Base and Varbase Events Base. [#3616588](https://www.drupal.org/i/3616588)
- Switched the functional testing suite to the Varbase functional testing suite, with a shared install, caching and gating jobs. [#3615980](https://www.drupal.org/i/3615980)
- Merged the per-suite test reports into one Create reports pipeline job. [#3616081](https://www.drupal.org/i/3616081)

### Fixes
- Require a released Varbase Patches instead of the `11.0.x-dev` branch. [#3617362](https://www.drupal.org/i/3617362)
- Added the search index view modes and displays for the content types and taxonomy terms. [#3617242](https://www.drupal.org/i/3617242)
- List real events, news and programs on the Home page instead of static cards. [#3616545](https://www.drupal.org/i/3616545)

## [1.0.0-alpha1] - 2026-08-09
### Added
- Initial release of the Educare site template recipe.

[Unreleased]: https://git.drupalcode.org/project/educare/-/compare/1.0.21...1.0.x
[1.0.21]: https://git.drupalcode.org/project/educare/-/compare/1.0.20...1.0.21
[1.0.20]: https://git.drupalcode.org/project/educare/-/compare/1.0.19...1.0.20
[1.0.19]: https://git.drupalcode.org/project/educare/-/compare/1.0.18...1.0.19
[1.0.18]: https://git.drupalcode.org/project/educare/-/compare/1.0.17...1.0.18
[1.0.17]: https://git.drupalcode.org/project/educare/-/compare/1.0.16...1.0.17
[1.0.16]: https://git.drupalcode.org/project/educare/-/compare/1.0.15...1.0.16
[1.0.15]: https://git.drupalcode.org/project/educare/-/compare/1.0.14...1.0.15
[1.0.14]: https://git.drupalcode.org/project/educare/-/compare/1.0.12...1.0.14
[1.0.12]: https://git.drupalcode.org/project/educare/-/compare/1.0.11...1.0.12
[1.0.11]: https://git.drupalcode.org/project/educare/-/compare/1.0.10...1.0.11
[1.0.10]: https://git.drupalcode.org/project/educare/-/compare/1.0.9...1.0.10
[1.0.9]: https://git.drupalcode.org/project/educare/-/compare/1.0.8...1.0.9
[1.0.8]: https://git.drupalcode.org/project/educare/-/compare/1.0.7...1.0.8
[1.0.7]: https://git.drupalcode.org/project/educare/-/compare/1.0.6...1.0.7
[1.0.6]: https://git.drupalcode.org/project/educare/-/compare/1.0.5...1.0.6
[1.0.5]: https://git.drupalcode.org/project/educare/-/compare/1.0.4...1.0.5
[1.0.4]: https://git.drupalcode.org/project/educare/-/compare/1.0.3...1.0.4
[1.0.3]: https://git.drupalcode.org/project/educare/-/compare/1.0.2...1.0.3
[1.0.2]: https://git.drupalcode.org/project/educare/-/compare/1.0.1...1.0.2
[1.0.1]: https://git.drupalcode.org/project/educare/-/compare/1.0.0...1.0.1
[1.0.0]: https://git.drupalcode.org/project/educare/-/compare/1.0.0-rc1...1.0.0
[1.0.0-rc1]: https://git.drupalcode.org/project/educare/-/compare/1.0.0-beta1...1.0.0-rc1
[1.0.0-beta1]: https://git.drupalcode.org/project/educare/-/compare/1.0.0-alpha3...1.0.0-beta1
[1.0.0-alpha3]: https://git.drupalcode.org/project/educare/-/compare/1.0.0-alpha2...1.0.0-alpha3
[1.0.0-alpha2]: https://git.drupalcode.org/project/educare/-/compare/1.0.0-alpha1...1.0.0-alpha2
[1.0.0-alpha1]: https://git.drupalcode.org/project/educare/-/tags/1.0.0-alpha1
