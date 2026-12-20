local chunk, err = loadfile(arg[1])
if not chunk then
  io.stderr:write(err .. "\n")
  os.exit(1)
end
print("syntax OK")
