return {
  extend = function(list1, list2)
    for key, value in pairs(list2) do
      if type(key) == "number" then
        table.insert(list1, value)
      end
    end

    return list1
  end,

  defaultString = function(str, defaultStr)
    return str or (defaultStr or "")
  end,
}
