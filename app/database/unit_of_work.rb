class UnitOfWork
  def transaction(isolation: :read_committed, contex: nil)
    raise NotImplementedError
  end

  def repository
    raise NotImplementedError
  end
end
