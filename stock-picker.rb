def stockPicker(prices)
  bestTradeValue = -10000
  bestTradeDay = [0,0]
  prices.reverse_each.with_index do |reverseDay, reverseDayIndex|
    # map back to original index
    sellIndex = prices.length - 1 - reverseDayIndex
    prices.each_with_index do |forwardDay, forwardDayIndex|
      # buy must be before sell
      next unless forwardDayIndex < sellIndex
      profit = reverseDay - forwardDay
      if profit > bestTradeValue
        bestTradeValue = profit
        bestTradeDay = [forwardDayIndex, sellIndex]
      end
    end
  end
bestTradeDay
end

test = stockPicker([17,3,6,9,15,8,6,1,10])

puts test