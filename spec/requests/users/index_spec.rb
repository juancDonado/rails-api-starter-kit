require "rails_helper"

describe "GET /api/v1/users" do
  let(:headers) { { "Authorization" => "Bearer test-token" } }

  before do
    create_list(:user, 3, status: true)
    get "/api/v1/user?page=2&per_page=1", headers: headers
  end

  it_behaves_like "success response"

  it "returns paginated users" do
    expect(response).to have_http_status(:ok)
    expect(json["data"].size).to eq(1)
    expect(json["meta"]).to include(
      "current_page" => 2,
      "per_page" => 1,
      "total_count" => 3,
      "total_pages" => 3
    )
  end
end
