@any @regression @search
Feature: Search results - The /search results page
      As a site visitor
      I want the search results page to lead with its own heading and search box
      So that I can read what I searched for, refine it in place, and open any
      result from a single, unambiguous link.

  # The results page is a Drupal Canvas page with its own heading.
  # Exactly one - a second one would break the heading order for everybody.
  @check @a11y @local @development @staging @production
  Scenario: The results page carries exactly one first-level heading
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
     Then the "search page heading" should be visible
      And "main h1" should have a count of 1

  # The box has to be on the page itself, not only in the header panel, and it
  # has to sit under the heading and above the result count.
  @check @local @development @staging @production
  Scenario: The filter bar renders inline, between the heading and the summary
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
     Then the "search filter bar" should be visible
      And the "search field" should be visible
      And the "search submit" should be visible
      And the element "[id^=views-exposed-form-search-results-block]" should appear after the element "main h1"
      And the element ".view-search .view-header" should appear after the element "[id^=views-exposed-form-search-results-block]"

  # The box arrives filled in with what was searched for, so refining is an
  # edit rather than a retype.
  @check @local @development @staging @production
  Scenario: The inline search box carries the current query
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
     Then the "search field" should have the value "education"

  # The result summary the view header carries.
  @check @local @development @staging @production
  Scenario: The results page states how many results it is showing
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
     Then the search results should be counted

  # Each result is one row with one heading and one link.
  @check @local @development @staging @production
  Scenario: Every result row has one heading and one link
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
      And I remember the result total
     Then every search result row should have one heading and one link

  # The main pages are Canvas pages, listed with the same card.
  @check @local @development @staging @production
  Scenario: The search finds a main page of the site
    Given I am an anonymous user
     When I go to "/search?keywords=contact"
      And I wait until the page is loaded
     Then ".view-search .views-row:first-child h2" should have text "Contact Us"
      And ".view-search .views-row:first-child a.stretched-link[href='/contact-us']" should have a count of 1

  # "vaccine" stands in the text of this news post, not in its title.
  @check @local @development @staging @production
  Scenario: The search finds a word from the text of a news post
    Given I am an anonymous user
     When I go to "/search?keywords=vaccine"
      And I wait until the page is loaded
     Then I should see "Global Health Symposium"

  # Many results share one relevance. Without a second order they would move
  # between the pages: some shown twice, others never.
  @check @local @development
  Scenario: Every result is on one page of the results only
    Given I am an anonymous user
     Then no ".view-display-id-results_block .view-content a" link should be on two pages of "/search?keywords=the"

  # Refining from the results page has to work the same way as from the header.
  @check @local @development @staging @production
  Scenario: Refining the query from the results page re-runs the search
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
      And I remember the result total
      And I refine the search to "scholarship"
     Then current url should have the "keywords" parameter with the "scholarship" value
      And the "search field" should have the value "scholarship"
      And the result total should be smaller than before

  # A query that matches nothing has to say so, in a readable notice rather
  # than a blank content region.
  @check @local @development @staging @production
  Scenario: A query with no matches shows a readable empty state
    Given I am an anonymous user
     When I go to "/search?keywords=xylophone+kumquat+zeppelin"
      And I wait until the page is loaded
     Then the "search page heading" should be visible
      And the "search filter bar" should be visible
      And the "search empty notice" should be visible
      And the "search rows" should have a count of 0

  # The results page is a normal page of the site: header and footer are whole.
  @check @local @development @staging @production
  Scenario: The results page keeps the site header and footer
    Given I am an anonymous user
     When I go to "/search?keywords=education"
      And I wait until the page is loaded
     Then the page should have a working header
      And the page should have a working footer
