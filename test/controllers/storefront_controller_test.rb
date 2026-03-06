require "test_helper"

class StorefrontControllerTest < ActionDispatch::IntegrationTest
  test "renders storefront homepage" do
    get root_url

    assert_response :success
    assert_select "h1", /Browse plugins like a record shop/
    assert_select "turbo-frame#showcase_panel"
    assert_select "article[data-storefront-target='product']", 12
    assert_select "section", /Basket/
    assert_select "input[data-storefront-target='searchInput']"
  end

  test "renders showcase frame" do
    get showcase_url("club-pressure")

    assert_response :success
    assert_select "turbo-frame#showcase_panel"
    assert_select "h4", /Atlas Bass/
  end

  test "newsletter frame swaps to success state" do
    post newsletter_url, params: { email: "demo@example.com" }

    assert_response :success
    assert_select "turbo-frame#newsletter_signup"
    assert_select "strong", "demo@example.com"
  end

  test "newsletter frame validates blank emails" do
    post newsletter_url, params: { email: "" }

    assert_response :unprocessable_entity
    assert_select "turbo-frame#newsletter_signup"
    assert_select "p", /Add an email/
  end
end
