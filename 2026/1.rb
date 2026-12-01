counts = {}
top_3 = [ 0 ]
top_3_ids = [ 0 ]
bot_3 = [ 1000 ]
bot_3_ids = [ 10000 ]
File.open( 'inputs/1.txt' ) do |f|
  f.each_line do |id|
    counts[ id ] ||= 0
    counts[ id ] += 1
  end
end

counts.each do |id, count|
  top_3[0..2].each.with_index do |top_count, i|
    if count > top_count
      top_3.insert( i, count )
      top_3_ids.insert( i, id.to_i )
      break
    end
  end

  bot_3[0..2].each.with_index do |bot_count, i|
    if count < bot_count
      bot_3.insert( i, count )
      bot_3_ids.insert( i, id.to_i )
      break
    end
  end
end

p top_3[0..2]
p top_3_ids[0..2]

puts "prod: #{top_3_ids[0..2].reduce(1, :*)}"

p bot_3[0..2]
p bot_3_ids[0..2]

puts "prod: #{bot_3_ids[0..2].reduce(1, :*)}"