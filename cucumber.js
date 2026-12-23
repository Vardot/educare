// cucumber-js configuration for the Educare Varbase functional testing suite.
//
// Drives the whole Educare site through the browser with @vardot/varbase-e2e (>= 2.0.1).
//   yarn test                # all features (tests/features/**)
//   yarn test:chromium       # force chromium
//   yarn test:headed         # headed debug run
//
// Run against any Educare install by setting LAUNCH_URL:
//   LAUNCH_URL=https://my-educare.ddev.site yarn test:chromium
//
// Reports land in tests/reports/. Disable the auto HTML hook with
// VARBASE_E2E_REPORT_DISABLE=1 and run `yarn generate-reports` in CI instead.

// Cucumber step timeout. varbase-e2e calls setDefaultTimeout() when its step
// definitions load, which overrides the `timeout` key below, so a value set
// there alone is silently ignored. VARBASE_E2E_STEP_TIMEOUT is the supported
// way to raise it (@vardot/varbase-e2e >= 2.0.6), and setting it here covers
// local runs and CI alike. An explicit value in the environment still wins.
process.env.VARBASE_E2E_STEP_TIMEOUT =
  process.env.VARBASE_E2E_STEP_TIMEOUT || '60000';

module.exports = {
  default: {
    // Must exceed Playwright's default 30s so the try/catch wrappers in the
    // step files surface a friendly Playwright error before cucumber's raw
    // "function timed out". Kept in step with VARBASE_E2E_STEP_TIMEOUT above,
    // which is what actually takes effect.
    timeout: 60000,
    // Retry once to absorb transient step/assertion timeouts from cumulative
    // load on a single heavy site. Override per run with --retry N.
    retry: 1,
    // tsx/cjs registers a require() hook so cucumber-js loads both `.js`
    // and `.ts` step files with no build step.
    requireModule: ['tsx/cjs'],
    require: [
      'node_modules/@vardot/varbase-e2e/tests/step-definitions/**/*.js',          // Varbase E2E core step definitions.
      'tests/step-definitions/**/*.js',                                  // Educare custom step definitions.
    ],
    // FEATURES lets CI run one feature folder per job (e.g.
    // FEATURES="tests/features/01-website-base-requirements/**/*.feature");
    // unset locally runs the whole suite.
    paths: [process.env.FEATURES || 'tests/features/**/*.feature'],
    format: [
      // Coloured Gherkin output so the CI log shows every Feature / Scenario /
      // Step. @cucumber/pretty-formatter is pinned to a cucumber-js-compatible
      // version via package.json overrides (npm) + resolutions (yarn); the JSON
      // report below is what the HTML/PDF report is generated from.
      '@cucumber/pretty-formatter',
      'json:tests/reports/' + (process.env.CUCUMBER_JSON || 'cucumber_report') + '.json',
    ],
    formatOptions: {
      theme: {
        'feature keyword': ['bold', 'blue'],
        'feature name': ['blue', 'underline'],
        'feature description': ['blueBright'],
        'scenario keyword': ['bold', 'magenta'],
        'scenario name': ['magenta', 'underline'],
        'step keyword': ['bold', 'green'],
        'step text': ['greenBright', 'italic'],
      },
    },
    worldParameters: {
      launchUrl: process.env.LAUNCH_URL || process.env.DDEV_PRIMARY_URL || 'https://localhost',
      users: {
        "webmaster": {
          "username": "webmaster",
          "email": "webmaster@vardot.com",
          "password": "dD.123123ddd"
        },
        "Normal user": {
          "email": "test.authenticated@vardot.com",
          "password": "dD.123123ddd"
        },
        "Content editor": {
          "email": "test.content_editor@vardot.com",
          "password": "dD.123123ddd"
        },
        "Content admin": {
          "email": "test.content_admin@vardot.com",
          "password": "dD.123123ddd"
        },
        "SEO admin": {
          "email": "test.seo_admin@vardot.com",
          "password": "dD.123123ddd"
        },
        "Site admin": {
          "email": "test.site_admin@vardot.com",
          "password": "dD.123123ddd"
        },
        "Super admin": {
          "email": "test.super_admin@vardot.com",
          "password": "dD.123123ddd"
        }
      },
      minWaitTime: {
        // Per-navigation settle budget. Educare is built on Varbase (admin theme
        // + AI widgets); 8s gives slow admin pages time to render before the
        // next step's fixed 5s `should see` assertion runs.
        page: 8000,
        before_scenario: 0,
        after_scenario: 0,
        before_step: 0,
        after_step: 0,
      },
      selectors: {
        css: {},
        xpath: {},
        filesPath: './tests/selectors/',
        files: ['educare-theme.json'],
        offset: 60,
        breakpoints: {
          xs:   { width: 375,  height: 667  },
          sm:   { width: 576,  height: 800  },
          md:   { width: 768,  height: 1024 },
          lg:   { width: 992,  height: 768  },
          xl:   { width: 1200, height: 900  },
          xxl:  { width: 1400, height: 900  },
          xxxl: { width: 1920, height: 1080, default: true },
        },
      },
      screenshot: {
        dir: './tests/screenshots',
        purge: false,
        onFailed: true,
        onEveryStep: false,
        alwaysFullscreen: false,
        failedPrefix: 'failed_',
        filenamePattern: '{datetime}.{feature_file}.feature_{step_line}.{ext}',
        filenamePatternFailed: '{failed_prefix}{datetime}.{feature_file}.feature_{step_line}.{ext}',
        infoTypes: '',
      },
      video: {
        mode: process.env.VARBASE_E2E_VIDEO || 'on-failure',
        dir: './tests/videos',
        size: { width: 1920, height: 1080 },
        filenamePattern: '{datetime}.{feature_file}.{scenario}.{status}.{ext}',
      },
      javascript: {
        // Report collected JavaScript console/page errors at scenario end.
        // Do NOT tag scenarios @javascript — in varbase-e2e that tag forces
        // 'fail' mode.
        mode: process.env.VARBASE_E2E_JS_ERROR_MODE || 'warn',
        levels: ['error'],
        ignore: '',
        beforeScenario: false,
        afterScenario: true,
      },
    },
  },
};
