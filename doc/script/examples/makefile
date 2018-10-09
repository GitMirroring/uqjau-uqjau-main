# IMPORTANT: run this using '_make' function (passes -R to make and more..); instead of 'make;

# Notice templ.sh.m4 is a dependency for last 3 targets so:
#     less templ.sh.m4

# WARNING: you can not easily use m4_changequote.
# The XX_CHOICE stuff depends on 'm4_bmatch' which provided by 'autom4te' 
# in m4sugar.m4

# define _29r dir macros
TMPF:=$(shell tmpf=$$(mktemp /tmp/ddefs.XXXXXXXXX);_29r_dirdefs-make > $$tmpf;echo $$tmpf)
$(foreach L,$(shell set -- $$(wc -l $(TMPF)); seq $$1),$(eval $(shell sed -ne $(L)p $(TMPF))))
$(shell rm -f $(TMPF))

.PHONY: default
default :
	: to prevent running default in makefile_29r

# to deal w/'updating makegfiles...'
$(_29lib)/makefile_29r :;

include $(_29lib)/makefile_29r

.PHONY: all clean
ALL = \
    templ-anydir.sh.__m4 \
    templ-anydir.sh._m4 \
    templ-anydir.sh \
    templ-fancy.sh.__m4 \
    templ-fancy.sh._m4 \
    templ-fancy.sh \
    templ-anydir.sh.__m4 \
    templ-anydir.sh._m4 \
    templ-anydir.sh \
    templ.sh._m4  \
    templ.sh \
    templ.pl \
    sh_min.sh \
    # end of list

all: $(ALL)

clean:
	rm -f \
		 templ-anydir.sh._m4 \
		 templ-anydir.sh \
		 templ-fancy.sh._m4 \
		 templ-fancy.sh \
		 templ-anydir.sh._m4 \
		 templ-anydir.sh \
		 templ.sh \
		 templ.sh._m4 \
		 templ.pl \
		 sh_min.sh \
		 # end of list

_m4ext := _m4

%._m4 : %.__m4
	_m4 $(_29lib)/_29r_sh.m4 $< > $@
	test -f $@ && chmod +w $@
	chmod --reference=$< $@

templ-anydir.sh.__m4: templ.sh.m4
	echo 'm4_define([XX_CHOICE],[anywhere])dnl'  >/tmp/init.m4
	autom4te -f -l autoconf /tmp/init.m4 $< >$@
	chmod u+x,g+x $@
	touch RCS/$@,v
	$(_29c)/_license_add $@

templ-fancy.sh.__m4: templ.sh.m4 
	echo 'm4_define([XX_CHOICE],[fancy])dnl'  >/tmp/init.m4
	autom4te -f -l autoconf /tmp/init.m4 $< >$@
	  #added -f before Sun 21 Mar 2010 
	chmod u+x,g+x $@
	touch RCS/$@,v
	$(_29c)/_license_add $@

templ.sh.__m4:       templ.sh.m4 
	echo 'm4_define([XX_CHOICE],[simple])dnl' >/tmp/init.m4
	autom4te -f -l autoconf /tmp/init.m4 $< >$@
	chmod u+x,g+x $@
	touch RCS/$@,v
	$(_29c)/_license_add $@

newer:;
