class LoggerUtil
  def info(message, data = {})
    log(:info, message, data)
  end

  def error(message, error = nil, data = {})
    log(:error, message, data.merge(error: error&.message))
  end

  def warn(message, data = {})
    log(:warn, message, data)
  end

  def log_request_data(env)
    env.each do |key, value|
      puts "#{key}: #{value}"
    end
  end

  private

  def log(level, message, data)
    source = caller_name
    # Formato exacto: [Nombre] mensaje | {json}
    formatted = "[#{source}] #{message}"
    formatted += " | #{data.to_json}" unless data.empty?

    actual_logger.send(level, formatted)
  end

  def actual_logger
    @actual_logger ||= defined?(Rails) ? Rails.logger : Logger.new($stdout)
  end

  def caller_name
    # Buscamos la primera línea del stack que no sea este archivo
    relevant_line = caller.find { |line| !line.include?("logger_util.rb") }

    # Extrae el nombre del archivo y lo pone en CamelCase
    if relevant_line =~ %r{/(
\w+)\.rb}
      ::Regexp.last_match(1).underscore.camelize
    else
      "App"
    end
  end
end
