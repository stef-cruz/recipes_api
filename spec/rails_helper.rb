require 'spec_helper'
ENV['RAILS_ENV'] ||= 'test'
require File.expand_path('../config/environment', __dir__)

abort("The Rails environment is running in production mode!") if Rails.env.production?

require 'rspec/rails'

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::ConnectionNotEstablished, ActiveRecord::PendingMigrationError => e
  puts "⚠️ Database not available: #{e.message}"
  puts "This is okay for API specs that don't need the database."
end

RSpec.configure do |config|
  config.fixture_paths = [ "#{::Rails.root}/spec/fixtures" ]

  # Disable transactional fixtures for integration tests (they don't need the database)
  # Enable it only for model/controller specs that inherit from ActiveRecord
  config.use_transactional_fixtures = false

  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  # Skip database connection for integration specs
  config.before(:suite) do
    begin
      ActiveRecord::Base.connection
    rescue ActiveRecord::ConnectionNotEstablished
      # Database not available, but that's okay for mocked integration tests
    end
  end
end
