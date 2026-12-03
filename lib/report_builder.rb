# frozen_string_literal: true

# Builds a short text report from a list of rows.
class ReportBuilder
  def initialize(rows)
    @rows = rows
  end

  def render
    lines = []
    @rows.each do |row|
      lines  << "#{row[:name]}: #{row[:value]}"
    end
    lines.join("\n")
  end
end
