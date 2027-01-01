@any @regression @content @news
Feature: News - News article
      As a site visitor
      I want a News article page with its title, body and related stories
      So that I can read a story and find more like it.

  # A News full page renders its title and lead paragraph, a "Share" block and a
  # "Stories you may also like" related section, whose stories are cards with a
  # picture. The featured image renders through drimage as a wide picture.
  @check @local @development @staging @production
  Scenario: A news article renders its title, share and related stories
    Given I am an anonymous user
     When I go to "/news/first-year-students-reflect-their-first-semester-campus"
      And I wait until the page is loaded
     Then the page should have a main landmark
      And I should see "Share"
      And I should see "Stories you may also like"
      And "main .view-news .card-impressed img" should be visible
      And "main img" should be visible

  # Only one other story has the first tag of this article. The list reads all
  # tags, so three stories are shown, as in the design.
  @check @local @development @staging @production
  Scenario: A news article shows three related stories
    Given I am an anonymous user
     When I go to "/news/university-signs-exchange-partnership-three-new-international-campuses"
      And I wait until the page is loaded
     Then ".view-display-id-related .card-impressed" should have a count of 3

  # The article page carries a breadcrumb back to the News listing.
  @check @local @development @staging @production
  Scenario: A news article links back to the News section
    Given I am an anonymous user
     When I go to "/news/first-year-students-reflect-their-first-semester-campus"
      And I wait until the page is loaded
     Then "nav[aria-label='breadcrumb']" should be visible
      And "nav[aria-label='breadcrumb'] a[href='/news']" should have a count of 1
