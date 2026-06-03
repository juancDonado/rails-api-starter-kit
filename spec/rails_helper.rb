# frozen_string_literal: true

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

# Abort if production
abort("The Rails environment is running in production mode!") if Rails.env.production?

require "rspec/rails"

# Loads support files (helpers, shared examples, etc.)
Rails.root.glob("spec/support/**/*.rb").sort.each { |f| require f }

# Prevent pending migrations
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

RSpec.configure do |config|
  # =========================
  # FACTORY BOT
  # =========================
  config.include FactoryBot::Syntax::Methods

  # =========================
  # REQUEST HELPERS
  # =========================
  config.include JsonHelper, type: :request

  # =========================
  # RSpec behavior
  # =========================

  # Automatically infer type (:request, :model, etc.)
  config.infer_spec_type_from_file_location!

  # Transactional tests (DB rollback)
  config.use_transactional_fixtures = true

  # Clean backtrace from Rails gems
  config.filter_rails_from_backtrace!

  # =========================
  # OPTIONAL (recommended later)
  # =========================

  # If you want to auto-reload factories in big projects
  # config.before(:suite) { FactoryBot.reload }
end
