'use strict';

// The pages of the tags are in no menu, so only a test that opens them all can
// tell that they work.

const assert = require('assert');
const { When } = require('@cucumber/cucumber');

/**
 * Open every tag page of the site, and stay on the first one with a pager.
 *
 * A tag with more than ten items has the short pager ("Page 1"), which no other
 * listing of the site uses.
 *
 * Example #1: When I open every tag page and stay on the first one with a pager
 */
When(/^(?:I |we )*open every tag page and stay on the first one with a pager$/, { timeout: 180000 }, async function () {
  const base = this.launchUrl.replace(/\/$/, '');
  const faults = [];
  let tags = 0;
  let paged = '';
  for (let id = 1; id <= 200; id += 1) {
    const address = `${base}/taxonomy/term/${id}`;
    const response = await this.page.goto(address, { waitUntil: 'domcontentloaded' });
    if (response.status() === 404) break;
    tags += 1;
    if (response.status() !== 200) faults.push(`${address} answers ${response.status()}`);
    else if ((await this.page.locator('main h1').count()) !== 1) faults.push(`${address} has no title`);
    if (!paged && (await this.page.locator('main .pagination a[rel="next"]').count())) paged = address;
  }
  assert.ok(tags, 'The site has no tags.');
  assert.deepStrictEqual(faults, [], `These tag pages have a fault:\n${faults.join('\n')}`);
  assert.ok(paged, `None of the ${tags} tag pages has a pager.`);
  await this.page.goto(paged, { waitUntil: 'load' });
});
