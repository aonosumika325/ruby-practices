#!/usr/bin/env ruby

require 'date'
require 'optparse'

year = nil
month = nil
opt = OptionParser.new
opt.on('-y YEAR', Integer){|v| year = v }
opt.on('-m MONTH', Integer){|v| month = v }
opt.parse!(ARGV)

today = Date.today
year ||= today.year
month ||= today.month

first_date = Date.new(year, month, 1)
last_date = Date.new(year, month, -1)
puts "#{month}月 #{year}".center(20)
puts "日 月 火 水 木 金 土"

print "   " * first_date.wday
(first_date..last_date).each do |date|
  print date.day.to_s.rjust(2) + " "
  print "\n" if date.wday == 6
end
print "\n" unless last_date.wday == 6
