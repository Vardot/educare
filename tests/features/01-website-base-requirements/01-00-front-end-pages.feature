@any @regression @smoke @content
Feature: Website Base Requirements - Front-end pages
      As a site visitor
      I want every Educare front-end page to be healthy
      So that I can navigate, read and trust the site on any page.

  # Walking skeleton for the Educare Varbase functional testing suite: proves the
  # LAUNCH_URL, the browser, the step definitions and the reports dir all work,
  # and that every Educare canvas page is structurally healthy for an anonymous
  # visitor. Each page must expose the base landmarks and declare a language.
  @check @local @development @staging @production
  Scenario Outline: The <name> page is healthy
    Given I am an anonymous user
     When I go to "<path>"
      And I wait until the page is loaded
     Then "header[role='banner']" should be visible
      And "footer[role='contentinfo']" should be visible
      And the page should have a main landmark
      And the page should have a navigation landmark
      And the page should have a skip link
      And the page should declare a language
      And the page should have a title

    Examples: Canvas pages
      | name         | path                  |
      | Home         | /                     |
      | About        | /about                |
      | Admissions   | /admissions           |
      | Student Life | /student-life         |
      | Research     | /research             |
      | News         | /news                 |
      | Events       | /events               |
      | Programs     | /programs             |
      | Contact Us   | /contact-us           |
      | Privacy      | /privacy-policy       |
      | Terms        | /terms-and-conditions |

  # A known piece of copy per landmark page proves the page rendered its own
  # content, not just a healthy shell.
  @check @local @development @staging @production
  Scenario Outline: The <name> page renders its own content
    Given I am an anonymous user
     When I go to "<path>"
      And I wait until the page is loaded
     Then I should see "<text>"

    Examples: Landmark copy
      | name     | path                  | text                     |
      | Home     | /                     | Shape Your Future        |
      | About    | /about                | We Are Here To Guide You |
      | News     | /news                 | Latest Updates           |
      | Events   | /events               | Upcoming Events          |
      | Programs | /programs             | All programs             |
      | Privacy  | /privacy-policy       | Privacy policy           |
      | Terms    | /terms-and-conditions | Terms and Conditions     |

  # The demo content keeps its pictures, in whatever order they are imported.
  @check @local @development @staging @production
  Scenario: The Home page shows its own pictures
    Given I am an anonymous user
     When I go to "/"
      And I wait until the page is loaded
     Then "main img[alt='Three students sitting and talking together on campus steps under blossoming trees']" should be visible
      And "main img[alt='Two students walking through campus while reading their notes']" should be visible
      And "main img[alt='Two students standing in front of library shelves holding a stack of textbooks']" should be visible
      And "main img[alt='Two students smiling and chatting as they walk across campus']" should be visible

  # Reads the recipe's own files, because the patterns are on no page of a new
  # site: only an editor who inserts one would meet a dead link.
  @check @local @development @staging @production
  Scenario: Every link and button in the pages, patterns and menus leads somewhere
    Given I am an anonymous user
     Then every button the recipe ships should have an address
      And every internal link the recipe ships should open

  @check @local @development
  Scenario: Every tag page opens, and a tag with many items has a pager
    Given I am an anonymous user
     When I open every tag page and stay on the first one with a pager
     Then I should see "Page 1"
     When I click on the link with the title "Go to next page"
      And I wait until the page is loaded
     Then I should see "Page 2"
      And the heading hierarchy should be valid
