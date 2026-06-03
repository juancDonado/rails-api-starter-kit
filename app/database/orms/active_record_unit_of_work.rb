# frozen_string_literal: true
module Orms
  class ActiveRecordUnitOfWork < UnitOfWork
    def transaction
      ActiveRecord::Base.transaction do
        yield self
      end
    end

    def repository(repo_class)
      repo_class.new(context: self)
    end
  end
end
