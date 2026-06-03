class QueryBuilder
  def initialize(relation)
    @relation = relation
  end

  def filter(filters)
    filters.each do |field, value|
      next if value.blank?

      @relation = @relation.where(field => value)
    end

    self
  end

  def sort(sort_params)
    sort_params.each do |field, direction|
      next if direction.blank?

      @relation = @relation.order(field => direction)
    end

    self
  end

  def paginate(params)
    @relation = @relation.page(params[:page].to_i).per(params[:per_page].to_i)
    self
  end

  def result
    @relation
  end
end
