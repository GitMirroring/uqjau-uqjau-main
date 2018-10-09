# attempt to manage all scripts w/ the $(prefix) string in their name

# "src" dirname keeps these tools from getting
# a symbolic link to scommands, commands or lib during config step

tofix = dirdefs  dirdefs-make  dirdefs-perl  m4defs

prefix = _29r_

startdir := $(PWD)

.PHONY: all

all:
	for f in $(tofix);\
  do \
    (set -x;cd ..; ln -sf $(notdir $(startdir))/$$f $(prefix)$$f) ;\
  done

