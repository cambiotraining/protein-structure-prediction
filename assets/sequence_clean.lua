function CodeBlock(block)

  local is_sequence = false

  for _, class in ipairs(block.classes) do
    if class == "dna" or
       class == "protein" or
       class == "sequence" then
      is_sequence = true
    end
  end

  if not is_sequence then
    return nil
  end

  local output = {}
  local sequence_lines = {}

  for line in block.text:gmatch("[^\r\n]+") do

    -- FASTA header: preserve as a separate line
    if line:match("^%s*>") then

      -- Flush accumulated sequence
      if #sequence_lines > 0 then
        table.insert(output, table.concat(sequence_lines))
        sequence_lines = {}
      end

      -- Preserve FASTA header
      table.insert(output, line)

    else

      -- Accumulate sequence, removing whitespace
      local clean_line = line:gsub("%s+", "")

      if clean_line ~= "" then
        table.insert(sequence_lines, clean_line)
      end

    end

  end

  -- Flush remaining sequence
  if #sequence_lines > 0 then
    table.insert(output, table.concat(sequence_lines))
  end

  block.text = table.concat(output, "\n")

  return block
end