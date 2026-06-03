RSpec.shared_examples "success response" do
  it "returns success structure" do
    expect(json["success"]).to eq(true)
    expect(json).to have_key("data")
  end
end

RSpec.shared_examples "error response" do
  it "returns error structure" do
    expect(json["success"]).to eq(false)
    expect(json).to have_key("error")
    expect(json["error"]).to have_key("code")
    expect(json["error"]).to have_key("message")
  end
end
