.PHONY: site clean preview

site:
	@./bootstrap -q
	${MAKE} -C public site

clean:
	@./bootstrap -q
	${MAKE} -C public clean

preview: site
	cd public && \
	IFS= read -r A < MY/var/A && \
	IFS= read -r perl < MY/var/bin/perl && \
	IFS= read -r b < MY/var/b && \
	$${perl} "$${A}"/bin/httpd.psgi -d $${b}
