#!/usr/bin/env ruby

require 'open-uri'
require 'csv'

BLOG_URL = "https://blog.xaviershay.com/books/"
CSV_PATH = File.join(__dir__, "books.csv")

# Fetch book titles from the blog
html = URI.open(BLOG_URL).read

# Extract book titles from links like /books/some-title.html
blog_books = html.scan(%r{/books/([^"]+)\.html}).flatten.uniq

# Normalize: convert slug to comparable title
def normalize(title)
  title
    .gsub(/-+/, ' ')
    .gsub(/[^a-z0-9 ]/i, '')
    .downcase
    .strip
end

blog_normalized = blog_books.map { |slug| [normalize(slug), slug] }.to_h

# Load CSV titles and normalize
csv_books = CSV.read(CSV_PATH, headers: true)
csv_normalized = csv_books.map { |row| normalize(row["title"]) }

# Find books on blog that aren't in CSV (match if CSV title starts with blog title)
missing = blog_normalized.keys.reject do |blog_title|
  csv_normalized.any? { |csv_title| csv_title.start_with?(blog_title) }
end

if missing.empty?
else
  missing.sort.each do |normalized_title|
    slug = blog_normalized[normalized_title]
    puts "  #{slug}"
  end
end
